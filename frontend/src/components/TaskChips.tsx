import type { TaskPriority, TaskStatus } from '../api/types';
import { statusLabels } from '../lib/tasks';

export function StatusChip({ status }: { status: TaskStatus }) {
  return <span className={`chip s-${status}`}>{statusLabels[status]}</span>;
}

export function PriorityChip({ priority }: { priority: TaskPriority }) {
  return <span className={`chip p-${priority}`}>{priority}</span>;
}
