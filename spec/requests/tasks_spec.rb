require 'rails_helper'

RSpec.describe "Tasks", type: :request do
  let!(:task1) { Task.create(title: 'Task 1', status: 'pending', due_date: '2026-02-20') }
  let!(:task2) { Task.create(title: 'Task 2', status: 'doing', due_date: '2026-02-21') }
  let!(:task3) { Task.create(title: 'Task 3', status: 'done', due_date: '2026-02-22') }

  describe "GET /tasks" do
    it "returns a success response" do
      get tasks_path
      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json.length).to eq(3)
    end

    it "filters by status" do
      get tasks_path, params: { status: 'pending' }
      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json.length).to eq(1)
      expect(json[0]['title']).to eq('Task 1')
    end

    it "filters by due_date" do
      get tasks_path, params: { due_date: '2026-02-21' }
      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json.length).to eq(1)
      expect(json[0]['title']).to eq('Task 2')
    end

    it "paginates results" do
      get tasks_path, params: { page: 1, per_page: 2 }
      json = JSON.parse(response.body)
      expect(json.length).to eq(2)
    end

    it "sorts by due_date desc" do
      get tasks_path, params: { sort_by: 'due_date', direction: 'desc' }
      json = JSON.parse(response.body)
      expect(json[0]['title']).to eq('Task 3')
    end
  end

  describe "GET /tasks/:id" do
    it "returns a specific task" do
      get task_path(task1)
      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json['title']).to eq('Task 1')
    end

    it "returns 404 for non-existent task" do
      get task_path(id: 999)
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /tasks" do
    it "creates a new task with valid attributes" do
      expect {
        post tasks_path, params: { task: { title: 'New Task', status: 'pending' } }
      }.to change(Task, :count).by(1)
      expect(response).to have_http_status(:created)
    end

    it "returns 422 with invalid attributes" do
      post tasks_path, params: { task: { title: 'No' } }
      expect(response).to have_http_status(:unprocessable_entity)
      json = JSON.parse(response.body)
      expect(json['errors']).to include("Title is too short (minimum is 3 characters)")
    end

    it "returns 422 with invalid status" do
         expect {
            post tasks_path, params: { task: { title: 'New Task', status: 'invalid' } }
         }.to raise_error(ArgumentError)
    end
  end

  describe "PATCH /tasks/:id" do
    it "updates the task" do
      patch task_path(task1), params: { task: { title: 'Updated Task' } }
      expect(response).to have_http_status(:success)
      expect(task1.reload.title).to eq('Updated Task')
    end

    it "returns 422 with invalid attributes" do
      patch task_path(task1), params: { task: { title: 'Ab' } }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "DELETE /tasks/:id" do
    it "deletes the task" do
      expect {
        delete task_path(task1)
      }.to change(Task, :count).by(-1)
      expect(response).to have_http_status(:no_content)
    end
  end
end
