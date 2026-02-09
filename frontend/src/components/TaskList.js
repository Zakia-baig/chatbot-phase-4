import React from 'react';

const TaskList = ({ tasks = [] }) => {
  return (
    <div className="task-list">
      <h2>Your Tasks</h2>
      {tasks.length > 0 ? (
        <ul>
          {tasks.map((task) => (
            <li key={task.id || task.text}>{task.text}</li>
          ))}
        </ul>
      ) : (
        <p>No tasks yet. Add a task to get started!</p>
      )}
    </div>
  );
};

export default TaskList;