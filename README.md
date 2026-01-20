# Generic TrueNAS SCALE SSL Setup

This script automates the creation of a self-signed certificate that is compatible with modern browsers like Chrome. It automatically detects your server's Hostname and IP.

## Installation
1. Log in to your TrueNAS SCALE shell (SSH or Web Shell).
2. Create the script: `nano generate_cert.sh`.
3. Paste the code, save, and exit.
4. Run the script:
   ```bash
   chmod +x generate_cert.sh
   ./generate_cert.sh

Applying the Certificate
Import: In the TrueNAS UI, go to Credentials > Certificates > Add. Select Type: Import Certificate.

Copy Data: Open truenas_cert.crt and truenas_cert.key in the shell using cat and paste the text into the UI fields.

Set GUI: Go to System Settings > General > GUI Settings. Choose your new certificate from the GUI SSL Certificate dropdown and click Save.
