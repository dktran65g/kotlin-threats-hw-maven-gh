# ----------- For documenation help, run: ----------
# socket --help
# socket scan --help
# socket scan create --help
# --------------------------------------------------
# --- Update scoekt CLI
# npm install -g socket 
# --------------------------------------------------

# (Preferred Method) Using socket cdxgen command generate the cdx.json file
# A CycloneDX file is a standardized way to represent a Software Bill of Materials (SBOM)
# 
rm -rf *.json

socket cdxgen -t mvn -o socket-gradle.cdx.json --install-deps --lifecycle build

# (Altnerative Method) Using Socekt manifest command to generate pom.xml manifest file.
# socket manifest gradle . --verbose

# Run the socket scan on OrgSlug, gnerate the report in the current directory
# socket scan create --org dktran65g --repo kotlin-gradle-test --report .
