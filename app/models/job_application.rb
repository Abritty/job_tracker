class JobApplication < ApplicationRecord
    has_one_attached :cv
    has_one_attached :cover_letter
    has_one_attached :job_description

    enum :stage, { draft: 0, applied: 1, hr_screen: 2, technical_interview: 3, onsite_interview: 4, rejected: 5, offer: 6 , ghosted: 7}

    # validates :company_name, :title, presence: true
    # validates :cv, content_type: ['application/pdf']
    # validates :cover_letter, content_type: ['application/pdf']
    # validates :notes, length: { maximum: 1000 }
end
