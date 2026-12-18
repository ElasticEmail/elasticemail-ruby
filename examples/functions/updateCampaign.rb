# Update Campaign
#
# Updates an existing campaign by name.
# Send it right away or later, depending on the status and options you set.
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
      subject: 'Hello again',
      template_name: 'hello_template'
    )
  ],
  recipients: ElasticEmail::CampaignRecipients.new(list_names: ['my list name'])
)

begin
  result = campaigns.campaigns_by_campaignname_put('hello campaign', campaign)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
