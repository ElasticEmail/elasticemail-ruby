# Add Campaign
#
# Creates a new campaign. It is saved as a draft here; with another status
# it is sent right away or at the scheduled time.
#
# Required API key access level: ModifyCampaigns

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

campaigns = ElasticEmail::CampaignsApi.new

campaign = ElasticEmail::CampaignToSave.new(
  name: 'hello campaign',
  status: ElasticEmail::CampaignStatus::DRAFT,
  content: [
    ElasticEmail::CampaignContent.new(
      from: 'myemail@domain.com',
      reply_to: 'myemail@domain.com',
      subject: 'Hello',
      template_name: 'hello_template'
    )
  ],
  recipients: ElasticEmail::CampaignRecipients.new(list_names: ['my list name'])
)

begin
  result = campaigns.campaigns_post(campaign)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
