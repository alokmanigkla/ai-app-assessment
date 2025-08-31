
#!/bin/bash

# ==============================================================================
#  App Modernization Assessment Tool - Local Environment Setup Script for macOS
# ==============================================================================
#
#  This script will:
#  1. Check for and install necessary tools (Homebrew, Python, GCloud SDK for emulators, Git).
#  2. Create the project directory structure for all functions.
#  3. Create the required `requirements.txt` file for each function.
#
#  To run:
#  1. Save this file as `setup_local_env.sh`.
#  2. Open your Terminal.
#  3. Make the script executable: chmod +x setup_local_env.sh
#  4. Run the script: ./setup_local_env.sh
#
# ==============================================================================

# --- Helper function for printing headers ---
print_header() {
    echo ""
    echo "================================================="
    echo "  $1"
    echo "================================================="
}

# --- Step 1: Check for and Install Prerequisites ---

print_header "Step 1: Checking Prerequisites"

# Check for Homebrew
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew not found. Please install it first by visiting https://brew.sh/"
    exit 1
else
    echo "✅ Homebrew is installed."
    echo "Updating Homebrew..."
    brew update
fi

# Install tools with Homebrew
echo "Installing Python, Google Cloud SDK (for emulators), and Git..."
brew install python google-cloud-sdk git

echo "✅ Core tools installed."

echo "Installing GCloud components: Firestore Emulator and GCS CLI..."
# We install these for local simulation, not for cloud deployment yet.
gcloud components install firestore-emulator gcs-cli -q # -q for quiet install

echo "✅ GCloud components for local emulation are installed."


# --- Step 2: Create Project Directory Structure ---

print_header "Step 2: Creating Project Directory Structure"

PROJECT_ROOT="app-assessment-tool"
mkdir -p "${PROJECT_ROOT}/start-assessment"
mkdir -p "${PROJECT_ROOT}/document-processor"
mkdir -p "${PROJECT_ROOT}/code-analyzer"
mkdir -p "${PROJECT_ROOT}/rag-analyzer"
mkdir -p "${PROJECT_ROOT}/frontend"
mkdir -p "${PROJECT_ROOT}/local_storage_uploads" # A bucket substitute

echo "✅ Directory structure created inside './${PROJECT_ROOT}'."


# --- Step 3: Create requirements.txt files ---

print_header "Step 3: Creating requirements.txt Files"

# start-assessment
cat <<EOF > "${PROJECT_ROOT}/start-assessment/requirements.txt"
functions-framework
google-cloud-firestore
google-cloud-storage
EOF
echo "Created requirements.txt for start-assessment."

# document-processor
cat <<EOF > "${PROJECT_ROOT}/document-processor/requirements.txt"
functions-framework
google-cloud-firestore
google-cloud-storage
PyPDF2
python-docx
openpyxl
EOF
echo "Created requirements.txt for document-processor."

# code-analyzer
cat <<EOF > "${PROJECT_ROOT}/code-analyzer/requirements.txt"
functions-framework
google-cloud-firestore
google-cloud-storage
lizard
radon
EOF
echo "Created requirements.txt for code-analyzer."

# rag-analyzer
cat <<EOF > "${PROJECT_ROOT}/rag-analyzer/requirements.txt"
functions-framework
google-cloud-firestore
langchain-google-vertexai
# Add credentials for local auth later if needed
# google-auth
EOF
echo "Created requirements.txt for rag-analyzer."

echo "✅ All requirements files created."

# --- Final Instructions ---

print_header "🎉 Environment Setup Complete! 🎉"
echo "Your local development environment is ready."
echo ""
echo "NEXT STEPS:"
echo "1. I will provide the Python code for each function. You will save it"
echo "   inside its corresponding directory as 'main.py'."
echo "2. Install Python packages for a function before you run it, for example:"
echo "   cd ${PROJECT_ROOT}/start-assessment && pip install -r requirements.txt"
echo ""
echo "3. We will then run the emulators and each function in its own terminal window."
echo ""

