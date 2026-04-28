<%-- views/user/list.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Users — LibraryMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-7xl mx-auto px-6 py-8">

    <%-- Header --%>
    <div class="flex items-center justify-between mb-8">
        <div>
            <h1 class="text-2xl font-semibold text-gray-900">Users</h1>
            <p class="text-sm text-gray-500 mt-1">Manage all registered library users</p>
        </div>
        <a href="${pageContext.request.contextPath}/users/register"
           class="inline-flex items-center gap-2 bg-indigo-600 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
            </svg>
            Add User
        </a>
    </div>

    <%-- Search --%>
    <form action="${pageContext.request.contextPath}/users/search" method="get"
          class="flex gap-3 mb-6">
        <input type="text" name="keyword" placeholder="Search by username or email..."
               value="${keyword}"
               class="flex-1 px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent bg-white"/>
        <button type="submit"
                class="px-5 py-2.5 bg-white border border-gray-200 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors">
            Search
        </button>
        <a href="${pageContext.request.contextPath}/users/list"
           class="px-5 py-2.5 text-sm text-gray-500 hover:text-gray-700 flex items-center transition-colors">
            Clear
        </a>
    </form>

    <%-- Stats --%>
    <div class="grid grid-cols-3 gap-4 mb-6">
        <div class="bg-white rounded-xl border border-gray-100 p-4">
            <p class="text-xs text-gray-500 uppercase tracking-wide font-medium">Total Users</p>
            <p class="text-2xl font-semibold text-gray-900 mt-1">${users.size()}</p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-4">
            <p class="text-xs text-gray-500 uppercase tracking-wide font-medium">Admins</p>
            <p class="text-2xl font-semibold text-purple-600 mt-1">
                <c:set var="adminCount" value="0"/>
                <jsp:useBean id="users" scope="request" type="java.util.List"/>
                <c:forEach var="u" items="${users}">
                    <c:if test="${u.membershipType == 'admin'}">
                        <c:set var="adminCount" value="${adminCount + 1}"/>
                    </c:if>
                </c:forEach>
                ${adminCount}
            </p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-4">
            <p class="text-xs text-gray-500 uppercase tracking-wide font-medium">Regular Users</p>
            <p class="text-2xl font-semibold text-indigo-600 mt-1">${users.size() - adminCount}</p>
        </div>
    </div>

    <%-- Table --%>
    <div class="bg-white rounded-xl border border-gray-100 overflow-hidden">
        <table class="w-full">
            <thead>
            <tr class="border-b border-gray-100 bg-gray-50">
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">User ID</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Username</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Email</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Role</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Actions</th>
            </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
            <c:choose>
                <c:when test="${empty users}">
                    <tr>
                        <td colspan="5" class="text-center py-16 text-gray-400">
                            <svg class="w-10 h-10 mx-auto mb-3 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                                      d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"></path>
                            </svg>
                            <p class="text-sm">No users found</p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="user" items="${users}">
                        <tr class="hover:bg-gray-50 transition-colors">
                            <td class="px-5 py-4 text-xs text-gray-400 font-mono">${user.id}</td>
                            <td class="px-5 py-4">
                                <div class="flex items-center gap-3">
                                    <div class="w-8 h-8 rounded-full flex items-center justify-center text-xs font-semibold
                                                ${user.membershipType == 'admin' ? 'bg-purple-100 text-purple-700' : 'bg-indigo-100 text-indigo-700'}">
                                            ${user.username.substring(0,1).toUpperCase()}
                                    </div>
                                    <span class="font-medium text-gray-900 text-sm">${user.username}</span>
                                </div>
                            </td>
                            <td class="px-5 py-4 text-sm text-gray-600">${user.email}</td>
                            <td class="px-5 py-4">
                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium
                                            ${user.membershipType == 'admin' ? 'bg-purple-50 text-purple-700' : 'bg-indigo-50 text-indigo-700'}">
                                                ${user.role}
                                        </span>
                            </td>
                            <td class="px-5 py-4">
                                <div class="flex items-center gap-3">
                                    <a href="${pageContext.request.contextPath}/users/edit?id=${user.id}"
                                       class="text-sm text-indigo-600 hover:text-indigo-800 font-medium transition-colors">
                                        Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/users/delete?id=${user.id}"
                                       onclick="return confirm('Delete user \'${user.username}\'? This cannot be undone.')"
                                       class="text-sm text-red-500 hover:text-red-700 font-medium transition-colors">
                                        Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
