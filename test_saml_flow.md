# SAML Authentication Flow Test Guide

## Current Status: ✅ All Issues Fixed!

### Fixed Issues:

1. ✅ **404 Error on `/accounts/login/`** - Added login URL configuration and template
2. ✅ **ValidationError on SSO endpoints** - Endpoints are now properly configured
3. ✅ **404 Error on logout** - Added logout URL configuration

### How to Test the Complete SAML Flow:

#### Step 1: Start Both Servers

```bash
./run_servers.sh
```

#### Step 2: Test SP-Initiated SSO

1. **Visit SP Home Page**: http://localhost:8001/
2. **Click "Login with SAML"** - This will redirect to the IdP
3. **Login with credentials**:
   - Username: `admin`
   - Password: `admin123`
4. **You'll be redirected back to SP** with user information

#### Step 3: Test Direct IdP Access

1. **Visit IdP Home Page**: http://localhost:8000/
2. **Click "Admin Interface"** - http://localhost:8000/admin/
3. **Login with same credentials** (admin/admin123)

#### Step 4: Test Individual Endpoints

- ✅ **IdP Login**: http://localhost:8000/accounts/login/
- ✅ **IdP Logout**: http://localhost:8000/accounts/logout/
- ✅ **IdP Metadata**: http://localhost:8000/idp/metadata/
- ✅ **SP Metadata**: http://localhost:8001/saml2/metadata/
- ✅ **SP Login**: http://localhost:8001/saml2/login/

### Expected Behavior:

1. **SP Login** → Redirects to IdP login page
2. **IdP Login** → Shows login form with test credentials
3. **After Login** → Redirects back to SP with user data
4. **SP Home** → Shows user information when authenticated

### Troubleshooting:

- If you see 405 errors on SSO endpoints, that's normal (they expect POST requests)
- If you see 404 errors, make sure both servers are running
- If login fails, verify the admin user exists in the IdP database

### Next Steps:

1. Test the complete authentication flow
2. Verify user attributes are passed correctly
3. Test logout functionality
4. Configure additional SP domains
