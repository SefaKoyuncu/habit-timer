/**
 * Habit data model for HabitTimer application
 */

/**
 * Represents a habit that can be tracked
 */
@Observed
export class Habit {
  @Track id: string;
  @Track name: string;
  @Track icon: string;
  @Track color: string;
  @Track todayDuration: number;
  @Track totalDuration: number;
  @Track lastActive: number;
  @Track averageHeartRate: number;

  constructor(id: string, name: string, icon: string, color: string, todayDuration: number = 0, totalDuration: number = 0, lastActive: number = 0, averageHeartRate: number = 0) {
    this.id = id;
    this.name = name;
    this.icon = icon;
    this.color = color;
    this.todayDuration = todayDuration;
    this.totalDuration = totalDuration;
    this.lastActive = lastActive;
    this.averageHeartRate = averageHeartRate;
  }
}

/**
 * Timer state for tracking active sessions
 */
export interface TimerState {
  isRunning: boolean;
  currentHabitId: string;
  startTime: number;
  elapsedTime: number;
}

/**
 * Daily record for habit tracking
 */
export interface DailyRecord {
  date: string;
  habitId: string;
  duration: number;
}

/**
 * Preferences storage keys
 */
export class StorageKeys {
  static readonly HABITS = 'habits';
  static readonly TIMER_STATE = 'timer_state';
  static readonly LAST_DATE = 'last_date';
}

export const DEFAULT_HABITS: Habit[] = [
  new Habit('reading', 'Reading', '📚', '#4A90E2'),
  new Habit('exercise', 'Exercise', '💪', '#E24A4A'),
  new Habit('meditation', 'Meditation', '🧘', '#9B59B6'),
  new Habit('study', 'Study', '📝', '#F39C12'),
  new Habit('practice', 'Practice', '🎸', '#1ABC9C')
];
