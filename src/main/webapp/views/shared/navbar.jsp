<%--
  Created by IntelliJ IDEA.
  User: dahambhanuka
  Date: 2026-04-17
  Time: 5:48 PM
  To change this template use File | Settings | File Templates.
--%>
<%-- views/shared/navbar.jsp --%>
<nav class="bg-white border-b border-gray-100 sticky top-0 z-50">
  <div class="max-w-7xl mx-auto px-6 py-0">
    <div class="flex items-center justify-between h-16">

      <%-- Logo --%>
      <a href="${pageContext.request.contextPath}/"
         class="flex items-center gap-3 group">
        <div class="w-8 h-8 bg-indigo-600 rounded-lg flex items-center justify-center">
          <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                  d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.746 0 3.332.477 4.5 1.253v13C19.832 18.477 18.246 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
          </svg>
        </div>
        <span class="font-semibold text-gray-900 text-lg tracking-tight">LibraryMS</span>
      </a>

      <%-- Nav links --%>
      <div class="hidden md:flex items-center gap-1">
        <a href="${pageContext.request.contextPath}/books/list"
           class="px-4 py-2 rounded-lg text-sm font-medium text-gray-600 hover:text-gray-900 hover:bg-gray-50 transition-colors">
          Books
        </a>
        <a href="${pageContext.request.contextPath}/authors/list"
           class="px-4 py-2 rounded-lg text-sm font-medium text-gray-600 hover:text-gray-900 hover:bg-gray-50 transition-colors">
          Authors
        </a>
        <a href="${pageContext.request.contextPath}/reviews/list"
           class="px-4 py-2 rounded-lg text-sm font-medium text-gray-600 hover:text-gray-900 hover:bg-gray-50 transition-colors">
          Reviews
        </a>
        <a href="${pageContext.request.contextPath}/users/list"
           class="px-4 py-2 rounded-lg text-sm font-medium text-gray-600 hover:text-gray-900 hover:bg-gray-50 transition-colors">
          Users
        </a>
      </div>

      <%-- Right side --%>
      <div class="flex items-center gap-3">
        <span class="text-sm text-gray-500">Admin</span>
        <div class="w-8 h-8 bg-indigo-100 rounded-full flex items-center justify-center">
          <span class="text-xs font-semibold text-indigo-700">A</span>
        </div>
      </div>
    </div>
  </div>
</nav>
