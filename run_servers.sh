#!/bin/bash

echo "Starting SAML IdP and SP servers..."

# Start IdP server
echo "Starting IdP server on port 8000..."
cd saml_idp
source idp_env/bin/activate
python3 manage.py runserver 8000 &
IDP_PID=$!

# Start SP server
echo "Starting SP server on port 8001..."
cd ../saml_sp
source sp_env/bin/activate
python3 manage.py runserver 8001 &
SP_PID=$!

echo "Servers started!"
echo "IdP: http://localhost:8000"
echo "SP: http://localhost:8001"
echo "IdP Admin: http://localhost:8000/admin/ (admin/admin123)"
echo "IdP Metadata: http://localhost:8000/idp/metadata/"
echo "SP Metadata: http://localhost:8001/saml2/metadata/"

echo ""
echo "Press Ctrl+C to stop both servers"

# Wait for user to stop
trap "echo 'Stopping servers...'; kill $IDP_PID $SP_PID; exit" INT
wait 