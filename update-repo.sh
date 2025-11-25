#!/bin/bash
# Script to generate APT repository metadata
set -e

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO_ROOT"

echo "Generating Packages files..."

# Generate Packages files for each architecture
for ARCH in amd64 arm64; do
    PACKAGES_FILE="dists/stable/main/binary-${ARCH}/Packages"

    # Create Packages file
    dpkg-scanpackages --arch "$ARCH" pool/main /dev/null > "$PACKAGES_FILE"

    # Create compressed versions
    gzip -9 -c "$PACKAGES_FILE" > "${PACKAGES_FILE}.gz"
    xz -9 -c "$PACKAGES_FILE" > "${PACKAGES_FILE}.xz"

    echo "  Generated $PACKAGES_FILE"
done

echo "Generating Release file..."

# Create Release file
cat > dists/stable/Release << EOF
Origin: Moth
Label: Moth APT Repository
Suite: stable
Codename: stable
Architectures: amd64 arm64
Components: main
Description: APT repository for Moth issue tracker
Date: $(date -R -u)
EOF

# Add file hashes to Release
echo "MD5Sum:" >> dists/stable/Release
find dists/stable/main -type f | while read file; do
    md5=$(md5sum "$file" | awk '{print $1}')
    size=$(stat -c%s "$file")
    name=$(echo "$file" | sed 's#dists/stable/##')
    printf " %s %8d %s\n" "$md5" "$size" "$name" >> dists/stable/Release
done

echo "SHA256:" >> dists/stable/Release
find dists/stable/main -type f | while read file; do
    sha256=$(sha256sum "$file" | awk '{print $1}')
    size=$(stat -c%s "$file")
    name=$(echo "$file" | sed 's#dists/stable/##')
    printf " %s %8d %s\n" "$sha256" "$size" "$name" >> dists/stable/Release
done

echo "Repository metadata generated successfully!"
echo ""
echo "To sign the Release file, run:"
echo "  gpg --default-key YOUR_KEY_ID -abs -o dists/stable/Release.gpg dists/stable/Release"
echo "  gpg --default-key YOUR_KEY_ID --clearsign -o dists/stable/InRelease dists/stable/Release"
