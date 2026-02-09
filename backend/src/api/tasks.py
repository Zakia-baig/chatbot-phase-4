from fastapi import APIRouter, HTTPException
from sqlmodel import Session, select
from typing import List
from ..models.task import Task
from ..services.database import get_session

router = APIRouter(tags=["tasks"])


@router.get("/tasks", response_model=List[Task])
async def get_tasks():
    """
    Get all tasks
    """
    try:
        with get_session() as session:
            tasks = session.exec(select(Task)).all()
            return tasks
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/tasks", response_model=Task)
async def create_task(text: str):
    """
    Create a new task
    """
    if not text or not text.strip():
        raise HTTPException(status_code=400, detail="Task text is required")

    try:
        with get_session() as session:
            task = Task(text=text.strip(), completed=False)
            session.add(task)
            session.commit()
            session.refresh(task)
            return task
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.put("/tasks/{task_id}", response_model=Task)
async def toggle_task(task_id: int):
    """
    Toggle task completion
    """
    try:
        with get_session() as session:
            task = session.get(Task, task_id)
            if not task:
                raise HTTPException(status_code=404, detail="Task not found")

            task.completed = not task.completed
            session.add(task)
            session.commit()
            session.refresh(task)
            return task
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.delete("/tasks/{task_id}")
async def delete_task(task_id: int):
    """
    Delete a task
    """
    try:
        with get_session() as session:
            task = session.get(Task, task_id)
            if not task:
                raise HTTPException(status_code=404, detail="Task not found")

            session.delete(task)
            session.commit()
            return {"message": "Task deleted"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
