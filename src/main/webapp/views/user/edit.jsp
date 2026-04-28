<%-- views/user/edit.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Edit User — LibraryMS</title>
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
    <span class="text-gray-900 font-medium">Edit User</span>
  </div>

  <div class="bg-white rounded-2xl border border-gray-100 p-8">

    <%-- Avatar --%>
    <div class="flex justify-center mb-6">
      <div class="w-16 h-16 rounded-full flex items-center justify-center font-semibold text-2xl
                    ${user.membershipType == 'admin' ? 'bg-purple-100 text-purple-500' : 'bg-indigo-100 text-indigo-500'}">
        ${user.username.substring(0,1).toUpperCase()}
      </div>
    </div>

    <h1 class="text-xl font-semibold text-gray-900 text-center mb-1">Edit User</h1>
    <p class="text-sm text-gray-500 text-center mb-8">
      Updating details for <strong>${user.username}</strong>
    </p>

    <form action="${pageContext.request.contextPath}/users/edit" method="post">
      <input type="hidden" name="id" value="${user.id}"/>

      <%-- User ID display (read-only) --%>
      <div class="mb-4 p-3 bg-gray-50 rounded-lg border border-gray-100">
        <p class="text-xs text-gray-400 font-medium mb-0.5">User ID</p>
        <p class="text-sm font-mono text-gray-600">${user.id}</p>
      </div>

      <%-- Membership Type Toggle --%>
      <div class="mb-5">
        <label class="block text-sm font-medium text-gray-700 mb-2">Membership Type</label>
        <div class="flex rounded-lg border border-gray-200 p-1 bg-gray-50 gap-1">
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="membershipType" value="regular"
                   class="sr-only"
            ${user.membershipType == 'regular' ? 'checked' : ''}
                   onchange="toggleMembership('regular')"/>
            <span id="lbl-regular"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium transition-all
                                  ${user.membershipType == 'regular' ? 'bg-white text-gray-900 shadow-sm' : 'text-gray-500'}">
                                Regular
                            </span>
          </label>
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="membershipType" value="admin"
                   class="sr-only"
            ${user.membershipType == 'admin' ? 'checked' : ''}
                   onchange="toggleMembership('admin')"/>
            <span id="lbl-admin"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium transition-all
                                  ${user.membershipType == 'admin' ? 'bg-white text-gray-900 shadow-sm' : 'text-gray-500'}">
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
          <input type="text" name="username" required
                 value="${user.username}"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Email <span class="text-red-500">*</span>
          </label>
          <input type="email" name="email" required
                 value="${user.email}"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            New Password
            <span class="text-gray-400 font-normal">(leave blank to keep current)</span>
          </label>
          <div class="relative">
            <input type="password" name="password" id="passwordInput"
                   placeholder="Enter new password"
                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent pr-10"/>
            <button type="button" onclick="togglePassword()"
                    class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600">
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                      d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                      d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
              </svg>
            </button>
          </div>
        </div>
      </div>

      <%-- Admin warning (shown if admin selected) --%>
      <div id="admin-notice"
           class="mt-5 p-3 rounded-lg border transition-all
                     ${user.membershipType == 'admin' ? 'bg-purple-50 border-purple-100' : 'hidden'}">
        <p class="text-xs text-purple-700 font-medium">
          ⚠ Admin users have full access to all system features.
        </p>
      </div>

      <%-- Actions --%>
      <div class="flex items-center gap-3 pt-6 border-t border-gray-100 mt-6">
        <button type="submit"
                class="flex-1 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
          Save Changes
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
  function togglePassword() {
    const input = document.getElementById('passwordInput');
    input.type = input.type === 'password' ? 'text' : 'password';
  }

  function toggleMembership(type) {
    const lblRegular = document.getElementById('lbl-regular');
    const lblAdmin   = document.getElementById('lbl-admin');
    const notice     = document.getElementById('admin-notice');

    if (type === 'admin') {
      lblAdmin.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblAdmin.classList.remove('text-gray-500');
      lblRegular.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblRegular.classList.add('text-gray-500');
      notice.classList.remove('hidden');
      notice.classList.add('bg-purple-50', 'border-purple-100');
    } else {
      lblRegular.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblRegular.classList.remove('text-gray-500');
      lblAdmin.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblAdmin.classList.add('text-gray-500');
      notice.classList.add('hidden');
    }
  }
</script>
</body>
</html>
