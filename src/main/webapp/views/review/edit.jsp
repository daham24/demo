<%-- views/review/edit.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Edit Review — LibraryMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-xl mx-auto px-6 py-10">

    <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
        <a href="${pageContext.request.contextPath}/reviews/list" class="hover:text-gray-900 transition-colors">Reviews</a>
        <span>/</span>
        <span class="text-gray-900 font-medium">Edit Review</span>
    </div>

    <div class="bg-white rounded-2xl border border-gray-100 p-8">
        <h1 class="text-xl font-semibold text-gray-900 mb-1">Edit Review</h1>
        <p class="text-sm text-gray-500 mb-8">Update your rating or comment.</p>

        <form action="${pageContext.request.contextPath}/reviews/edit" method="post">
            <input type="hidden" name="reviewId" value="${review.reviewId}"/>

            <%-- Star Rating --%>
            <div class="mb-5">
                <label class="block text-sm font-medium text-gray-700 mb-2">Rating <span class="text-red-500">*</span></label>
                <div class="flex gap-2">
                    <c:forEach begin="1" end="5" var="i">
                        <label class="cursor-pointer">
                            <input type="radio" name="rating" value="${i}" class="sr-only"
                                ${review.rating == i ? 'checked' : ''}
                                   onchange="updateStars(${i})"/>
                            <span class="text-3xl transition-colors select-none
                                    ${i <= review.rating ? 'text-amber-400' : 'text-gray-300'}"
                                  id="star-${i}">★</span>
                        </label>
                    </c:forEach>
                </div>
            </div>

            <%-- Comment --%>
            <div class="mb-6">
                <label class="block text-sm font-medium text-gray-700 mb-1">Comment <span class="text-red-500">*</span></label>
                <textarea name="comment" required rows="4"
                          class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-none">${review.comment}</textarea>
            </div>

            <div class="flex items-center gap-3 pt-4 border-t border-gray-100">
                <button type="submit"
                        class="px-6 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
                    Save Changes
                </button>
                <a href="${pageContext.request.contextPath}/reviews/list"
                   class="px-6 py-2.5 border border-gray-200 text-gray-600 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</div>

<script>
    function updateStars(selected) {
        for (let i = 1; i <= 5; i++) {
            const star = document.getElementById('star-' + i);
            star.classList.toggle('text-amber-400', i <= selected);
            star.classList.toggle('text-gray-300', i > selected);
        }
    }
</script>
</body>
</html>
