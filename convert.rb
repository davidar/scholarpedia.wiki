#!/usr/bin/env ruby
require 'rubygems'
require 'hpricot'
require 'gollum'
require 'gollum-lib'

wiki = Gollum::Wiki.new(".")

file = File.open("scholarpediaorg_w-20151102-current.xml", "r")
 
doc = Hpricot(file)

doc.search('/mediawiki/page').each do |el|
  title = el.at('title').inner_text
  content = el.at('text').inner_text
  commit = { :message => "Import MediaWiki page #{title} into Gollum",
             :name => 'David A Roberts',
             :email => 'd@vidr.cc' }
  begin
    puts "Writing page #{title}"
    wiki.write_page(title, :mediawiki, content, commit)
  rescue Gollum::DuplicatePageError => e
    p "Duplicate #{title}"
  end
end

file.close
