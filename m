Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DAC606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 19:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nIfvpfXj;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dWHymznk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E06B608D8;
	Mon, 14 Dec 2026 19:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pmOassbpV2cG; Mon, 14 Dec 2026 19:59:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C49560860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797278345;
	b=PevLur/nAV6f76Ryp/hr//4qMjLjjVMjyo6dNHe9ww069En0QxdCOwjTPxKpMmHnzPur
	 BCqkUNX00EcoujbNc04MQk9yeCEOHNepyLoCZluH4XnOYYO0qNQdQofQhFEn9Bg/ZhPh0
	 UpIGC5uA4+N9UKQ6E2I+rUkKmb8mUY+I3G/ROoSRqIpP8GB9afEreAKfgrHLCy80mMv1F
	 ffdLFr2uh931C1si2k+1X1cmaZE/TbJttgCZWKuZ95cT4VWquJd4j0zBy/32rV0wgDszB
	 bem71rGWY3GrClz9CCgPCDIr23Y+JKiGQ/h7tkIq3cD6fW712U4iGii4orhSZDy8l6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797278345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Session-Marker:X-Session-ID:DKIM-Signature:
	 X-HE-Tag:X-HE-Meta:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6hxXgdNmHOcWOUPbfe81buBQedgugzNFr/SynDJPOVg=;
	b=ejBzcf+R2PulSg0paazPkcRVPF5+ouhwi2r65GFeGB8l6WmXBt9ATYd6xsInGbFX6cau
	 RuCRLO8+HUujJJ8ZSFFOI4pHk8mClVc8zmsDZB5yDxOMzcB03frhSPQ6ugzqZJwZFGY/w
	 36TQz+wrne2Tk5uPwOuq7SDOwJ7xzVhkvl5OAbYaIb5K94i45TT9RHOTEgjgVW6eZqSa8
	 P04jb4wBwtIFN9jLBxx+toUhod2ItcE6T1n9Ocr1R7HYE6lKISsN3kfNNEuP4ckU4tnoL
	 NQ/X5PkrcMieJcNPj8XO5lzRnmH4yb/eGNZrSsaYAFmGSj4cJDEU1GioiTX77DCW0+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797278345;
	bh=6hxXgdNmHOcWOUPbfe81buBQedgugzNFr/SynDJPOVg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nIfvpfXjZIUJrl14HbfC3dFm3OaTMg+Uzeo3bL16AkCQcwueS9jSwNGf0qmaEPfW8
	 wPRvn1Ni60Bt74txI8IGqJeMjQ4Dz7wxqFVkzeW07/ldwjbuMsZai0Gx4W3RQtVRYM
	 kAvlzBBouiL9OkCDHBHZnLza7pA4cies4hPU3hqeF88fzACnsLQvuXYGcMecklM19C
	 9nt3jMvOzPrIAb/qClz3aFyyMugcpsyx45z+nM2MbXJ5JdJYDl5MF1p/1NeIjm0wTB
	 8eNYu4WI/H/Ty9B8or3ewLAF3okADGVhGG50phu2gzUksL3BfZsLcnNoXxBLynhTyL
	 Muj/Ec/Vbrrpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C49560860;
	Mon, 14 Dec 2026 19:59:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D9B30111
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 19:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CB6F8405A1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 19:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mIUTE8YYHPap for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 19:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B9A040586
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=216.40.44.10
X-Greylist: delayed 468 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 14 Dec 2026 19:59:02 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256
 header.s=dkim1 header.b=dWHymznk
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=216.40.44.10;
 helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org;
 receiver=<UNKNOWN> 
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com
 [216.40.44.10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6B9A040586
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 19:59:01 +0000 (UTC)
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
 by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C436120326;
 Mon, 14 Dec 2026 19:51:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by
 omf11.hostedemail.com (Postfix) with ESMTPA id 91EEB20029; 
 Mon, 14 Dec 2026 19:51:05 +0000 (UTC)
Date: Mon, 14 Dec 2026 14:51:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>,
 <stable@vger.kernel.org>, Junfeng Guo <junfeng.guo@intel.com>, Simon Horman
 <horms@kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek
 Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, Clark Williams
 <clrkwllms@kernel.org>, Dave Ertman <david.m.ertman@intel.com>, Mateusz
 Palczewski <mateusz.palczewski@intel.com>, Leon Romanovsky
 <leon@kernel.org>, "Rafal Rogalski" <rafalx.rogalski@intel.com>, Shiraz
 Saleem <shiraz.saleem@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, <intel-wired-lan@lists.osuosl.org>
Subject: Re: [PATCH net] ice: fix HSYMM register out-of-bounds in symmetric
 RSS XOR
Message-ID: <20261214145104.2dfa313a@gandalf.local.home>
In-Reply-To: <f33fc080-712e-4f1c-8838-84935ce35d77@intel.com>
References: <20261214145324.2823469-1-poros@redhat.com>
 <f33fc080-712e-4f1c-8838-84935ce35d77@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 91EEB20029
X-Stat-Signature: p9h8uwngjrkra1ui5xydn1dd99iygppn
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19bkWcxwzbE1IzmmWZ2FtBsaZLXcU7XIaM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding;
 s=dkim1; bh=6hxXgdNmHOcWOUPbfe81buBQedgugzNFr/SynDJPOVg=;
 b=dWHymznkQPZAQjb8BG/EGiE1oH4xPxiwFNXstpDtCr+vZAwnG1hBF2s02lwqieok2Hiz3vVMFNhRqJZE0lwyuHYq1Dcb9vqa7YbzYdzx7mb+DK0Y0JImIWdPlQ7DXZfTMwozKf6u/VKOrq3e/EeSjwUiacOBsBY4FlNd44M1kG4=
X-HE-Tag: 1797277865-670230
X-HE-Meta: U2FsdGVkX1/+/lIbFuM3AkTyQIvl2yCA11PXi1WgAQ0fhhckzecQ6IvzBSkP0ZhiLf6ZcJWZnwr9p1QdV93ig7N9WApz8WEfszwObLKTnxuAgXJLQvUyoukGxQrGg0tjGmT5o3sVwxHhX20k9EaR4iqDFABUBxN9wrtBb3+I6GNsgUI3JJMI1S+PxJcHCCPzWJcLWjpo6zQpJpsZxegmw6r/0VqtJB3fyAQTtjm5yAlMJW39ikKe2hoII6g/PEP4/Lqg4GWjycUZSOyBPmZOXKsL+yqszvmlWP+NALNMHsd1ndMW+Uc9TFZwnTF7B8j8CYKHdV8fohNM9JUqZOk4uIhTD0/FGIT6
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 15:53:00 +0100
Alexander Lobakin <aleksander.lobakin@intel.com> wrote:

> > Found by an AI-assisted review of the ice symmetric RSS path, verified on
> > E810 hardware through the complete VF virtchnl chain.
> > 
> > Fixes: 12ed3e5a03a8 ("ice: add flow parsing for GTP and new protocol field support")  
> 
> Cc: stable here with # 6.19+?

I don't think we add stable tags with a versions anymore (like the above "# 6.19+").
The Fixes tag takes care of that. When there's both a Cc: stable and a
Fixes tag, it means to backport to all stable kernels that have that commit
in it.

-- Steve
