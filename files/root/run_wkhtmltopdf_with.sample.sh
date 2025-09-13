#!/bin/sh
set -e
wkhtmltopdf sample.html sample.pdf
echo "PDF generated: sample.pdf"
gzip -c sample.pdf | base64 > sample.pdf.gz.b64
echo "sample.pdf.gz.b64 created.  To decode and decompress, copy-and-paste to this command's stdin:"
echo "  base64 -d | gunzip -c > sample.pdf"
