class ProjectsController < ApplicationController
  # ============================================
  # EXERCISE 41: Index with Pagination
  # ============================================
  # TODO: Implement index action that:
  # 1. Fetches all projects ordered by deadline (ascending)
  # 2. Paginates using Kaminari (page size: 10)
  # 3. Optionally filters by status if params[:status] is present
  # 4. Uses includes to avoid N+1 queries for department and employees
  #
  # Hint: @projects = Project.includes(...).order(...).page(params[:page])
  def index
  end

  # ============================================
  # EXERCISE 42: Show with Caching (Fragment Caching)
  # ============================================
  # TODO: Implement show action that:
  # 1. Finds project by id
  # 2. Increments view count (project.increment!(:view_count))
  # 3. Loads associated employees and tasks to avoid N+1
  #
  # NOTE: In the view, you'll use fragment caching with cache keys
  def show
  end

  # ============================================
  # EXERCISE 43: Search with Advanced Filtering
  # ============================================
  # TODO: Implement search action that:
  # 1. Accepts params[:query] for text search (name or description)
  # 2. Accepts params[:department_id] for filtering by department
  # 3. Accepts params[:status] for filtering by status
  # 4. Orders results by relevance (projects matching name first)
  # 5. Paginates results
  # 6. Uses Rails.cache for caching search results
  #
  # CRITICAL: Cache key should include all search parameters!
  # Cache key example: "projects/search/#{params[:query]}/#{params[:department_id]}/#{params[:status]}/page-#{params[:page]}"
  #
  # GOTCHA: When should this cache be invalidated?
  # Answer: When any project is created, updated, or deleted
  # OR use a short expiry time (e.g., 5 minutes)
  def search
    # TODO: Your implementation here
    # Hint:
    # cache_key = "projects/search/#{params[:query]}/#{params[:department_id]}/#{params[:status]}/page-#{params[:page]}"
    # @projects = Rails.cache.fetch(cache_key, expires_in: 5.minutes) do
    #   # ... your query logic here
    # end
  end

  # ============================================
  # EXERCISE 44: Bonus - Cache Invalidation
  # ============================================
  # TODO: Think about how to invalidate the search cache when projects change
  # In a real app, you might use:
  # 1. An after_commit callback in the Project model
  # 2. A cache sweeper
  # 3. Russian Doll caching with touch: true associations
  #
  # Which approach would you choose and why? Be ready to discuss!
end
