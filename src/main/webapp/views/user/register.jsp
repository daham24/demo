<%-- views/user/register.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register User — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-xl mx-auto px-6 py-10">

  <%-- Breadcrumb --%>
  <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
    <a href="${pageContext.request.contextPath}/users/list"
       class="hover:text-gray-900 transition-colors">Users</a>
    <span>/</span>
    <span class="text-gray-900 font-medium">Register User</span>
  </div>

  <div class="bg-white rounded-2xl border border-gray-100 p-8">

    <%-- Avatar placeholder --%>
    <div class="flex justify-center mb-6">
      <div class="w-16 h-16 rounded-full bg-indigo-100 flex items-center justify-center" id="avatarCircle">
        <span class="text-2xl font-semibold text-indigo-500" id="avatarLetter">?</span>
      </div>
    </div>

    <h1 class="text-xl font-semibold text-gray-900 text-center mb-1">Create New User</h1>
    <p class="text-sm text-gray-500 text-center mb-8">Fill in the details to register a user.</p>

    <form action="${pageContext.request.contextPath}/users/register" method="post">

      <%-- Membership Type Toggle --%>
      <div class="mb-6">
        <label class="block text-sm font-medium text-gray-700 mb-2">Membership Type</label>
        <div class="flex rounded-lg border border-gray-200 p-1 bg-gray-50 gap-1">
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="membershipType" value="regular"
                   class="sr-only" checked
                   onchange="toggleMembership('regular')"/>
            <span id="lbl-regular"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium bg-white text-gray-900 shadow-sm transition-all">
                                Regular
                            </span>
          </label>
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="membershipType" value="admin"
                   class="sr-only"
                   onchange="toggleMembership('admin')"/>
            <span id="lbl-admin"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium text-gray-500 transition-all">
                                Admin
                            </span>
          </label>
        </div>
      </div>

      <%-- Fields --%>
      <div class="space-y-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Username <span class="text-red-500">*</span>
          </label>
          <input type="text" name="username" id="usernameInput" required
                 placeholder="e.g. john_doe"
                 oninput="updateAvatar(this.value)"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Email <span class="text-red-500">*</span>
          </label>
          <input type="email" name="email" required
                 placeholder="user@email.com"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Password <span class="text-red-500">*</span>
          </label>
          <div class="relative">
            <input type="password" name="password" id="passwordInput" required
                   placeholder="Enter password"
                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent pr-10"/>
            <button type="button" onclick="togglePassword()"
                    class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600">
              <svg id="eyeIcon" class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                      d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                      d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
              </svg>
            </button>
          </div>
          <%-- Password strength indicator --%>
          <div class="mt-2 flex gap-1" id="strengthBars">
            <div class="h-1 flex-1 rounded-full bg-gray-200" id="bar1"></div>
            <div class="h-1 flex-1 rounded-full bg-gray-200" id="bar2"></div>
            <div class="h-1 flex-1 rounded-full bg-gray-200" id="bar3"></div>
            <div class="h-1 flex-1 rounded-full bg-gray-200" id="bar4"></div>
          </div>
          <p class="text-xs text-gray-400 mt-1" id="strengthLabel">Enter a password</p>
        </div>
      </div>

      <%-- Admin notice --%>
      <div id="admin-notice" class="hidden mt-5 p-3 bg-purple-50 border border-purple-100 rounded-lg">
        <p class="text-xs text-purple-700 font-medium">
          ⚠ Admin users have full access to all system features including user management.
        </p>
      </div>

      <%-- Actions --%>
      <div class="flex items-center gap-3 pt-6 border-t border-gray-100 mt-6">
        <button type="submit"
                class="flex-1 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
          Register User
        </button>
        <a href="${pageContext.request.contextPath}/users/list"
           class="flex-1 py-2.5 border border-gray-200 text-gray-600 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors text-center">
          Cancel
        </a>
      </div>
    </form>
  </div>
</div>

<script>
  // Update avatar circle with first letter of username
  function updateAvatar(val) {
    const letter = document.getElementById('avatarLetter');
    letter.textContent = val.length > 0 ? val[0].toUpperCase() : '?';
  }

  // Toggle password visibility
  function togglePassword() {
    const input = document.getElementById('passwordInput');
    input.type = input.type === 'password' ? 'text' : 'password';
  }

  // Password strength checker
  document.getElementById('passwordInput').addEventListener('input', function () {
    const val = this.value;
    let strength = 0;
    if (val.length >= 6)  strength++;
    if (val.length >= 10) strength++;
    if (/[A-Z]/.test(val) && /[0-9]/.test(val)) strength++;
    if (/[^A-Za-z0-9]/.test(val)) strength++;

    const colors = ['bg-red-400', 'bg-amber-400', 'bg-yellow-400', 'bg-emerald-400'];
    const labels = ['Weak', 'Fair', 'Good', 'Strong'];

    for (let i = 1; i <= 4; i++) {
      const bar = document.getElementById('bar' + i);
      bar.className = 'h-1 flex-1 rounded-full ' + (i <= strength ? colors[strength - 1] : 'bg-gray-200');
    }
    document.getElementById('strengthLabel').textContent =
            val.length === 0 ? 'Enter a password' : labels[strength - 1] || 'Weak';
  });

  // Membership type toggle
  function toggleMembership(type) {
    const lblRegular = document.getElementById('lbl-regular');
    const lblAdmin   = document.getElementById('lbl-admin');
    const notice     = document.getElementById('admin-notice');
    const avatar     = document.getElementById('avatarCircle');

    if (type === 'admin') {
      lblAdmin.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblAdmin.classList.remove('text-gray-500');
      lblRegular.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblRegular.classList.add('text-gray-500');
      notice.classList.remove('hidden');
      avatar.className = 'w-16 h-16 rounded-full bg-purple-100 flex items-center justify-center';
      document.getElementById('avatarLetter').className = 'text-2xl font-semibold text-purple-500';
    } else {
      lblRegular.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblRegular.classList.remove('text-gray-500');
      lblAdmin.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblAdmin.classList.add('text-gray-500');
      notice.classList.add('hidden');
      avatar.className = 'w-16 h-16 rounded-full bg-indigo-100 flex items-center justify-center';
      document.getElementById('avatarLetter').className = 'text-2xl font-semibold text-indigo-500';
    }
  }
</script>
</body>
</html>
