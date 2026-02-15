require 'rails_helper'

RSpec.describe Task, type: :model do
  describe 'validations' do
    it 'validates presence of title' do
      task = Task.new(title: nil)
      expect(task).not_to be_valid
      expect(task.errors[:title]).to include("can't be blank")
    end

    it 'validates length of title' do
      task = Task.new(title: 'Ab')
      expect(task).not_to be_valid
      expect(task.errors[:title]).to include("is too short (minimum is 3 characters)")
    end

    it 'validates presence of status' do
      task = Task.new(status: nil)
      expect(task).not_to be_valid
      expect(task.errors[:status]).to include("can't be blank")
    end

    it 'validates inclusion of status' do
      expect { Task.new(status: 'invalid') }.to raise_error(ArgumentError)
    end
  end

  describe 'enums' do
    it 'defines status enum' do
      expect(Task.statuses).to eq({ 'pending' => 'pending', 'doing' => 'doing', 'done' => 'done' })
    end
  end
end
