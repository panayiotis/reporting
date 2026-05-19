# frozen_string_literal: true

require_relative 'spec_helper'

describe Reporting do
  it 'has a version number' do
    _(Reporting::VERSION).wont_be_nil
  end

  it 'does something useful' do
    _(true).must_equal true
  end
end
