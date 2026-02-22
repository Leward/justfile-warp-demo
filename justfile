# Demo justfile for testing autocompletion

# Default recipe - shows available commands
default:
    @just --list

# Build the project
build:
    @echo "Building project..."
    @echo "Build complete!"

# Run tests
test:
    @echo "Running tests..."
    @echo "All tests passed!"

# Run linter
lint:
    @echo "Running linter..."
    @echo "No issues found!"

# Format code
format:
    @echo "Formatting code..."
    @echo "Code formatted!"

# Clean build artifacts
clean:
    @echo "Cleaning build artifacts..."
    @echo "Clean complete!"

# Start development server
dev:
    @echo "Starting development server..."
    @echo "Server running on http://localhost:3000"

# Deploy to production
deploy environment="staging":
    @echo "Deploying to {{environment}}..."
    @echo "Deployment complete!"

# Run database migrations
migrate:
    @echo "Running database migrations..."
    @echo "Migrations complete!"

# Seed database with test data
seed:
    @echo "Seeding database..."
    @echo "Database seeded!"

# Generate documentation
docs:
    @echo "Generating documentation..."
    @echo "Documentation generated!"

# Check project health
health-check:
    @echo "Running health check..."
    @echo "All systems operational!"
