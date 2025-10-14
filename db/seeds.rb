# Clear existing data
JobApplication.destroy_all

# Sample statuses
stages = %i[applied hr_screen onsite_interview ghosted rejected]

# Create sample job applications
10.times do
  JobApplication.create!(
    company_name: Faker::Company.name,
    title: Faker::Job.title,
    location: Faker::Address.city,
    date_applied: Faker::Date.between(from: 30.days.ago, to: Date.today),
    linkedin_reach_out: [ true, false ].sample,
    stage: stages.sample,
    notes: Faker::Lorem.paragraph,
  )
end

puts "🌱 Seeded #{JobApplication.count} job applications!"
