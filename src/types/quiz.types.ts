export interface UserAnswerInput {
  question_id: string;
  selected_option_id: string;
  time_spent_seconds?: number;
}

export interface CategoryScores {
  logical: number;
  spatial: number;
  numerical: number;
  memory: number;
  [key: string]: number;
}

export interface QuizSubmitPayload {
  /** Absent from the current frontend; sent by the previous one. */
  email?: string;
  iq_score: number;
  category_scores?: CategoryScores;
  duration_seconds?: number;
  language?: string;
  /** The landing-page gender pick; absent or null when there was none. */
  selected_gender?: 'male' | 'female' | null;
  landing_url_details?: {
    landing_url?: string;
    utm_source?: string;
    utm_medium?: string;
    utm_campaign?: string;
    referrer?: string;
  };
}
