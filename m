Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBDF606A335
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rbGmARHQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaDwyxtV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D9C080AA2;
	Wed,  9 Dec 2026 14:07:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i_BdSGJ-hzZa; Wed,  9 Dec 2026 14:07:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 036A280C35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825246;
	b=fNyOyLY1IvsTRD1cE9PG3QsVukKP0fT0HrrK7CfZ8OKvslM0/7zKVn1KAO44eA1KcZ34
	 R7b6MCAy1yhsOfMo3NZpnWhq2DR5T7g5tfgPk0EdY+KyPyp5MOnplnM5VcIQ21wmV08K3
	 NfyTfbzTcMT8PJ02DXmZebS2OzJ/15MtFCarm/tbWCciQ9UJ1hwfgcYL0qkUaPL/6gdNo
	 mRspiDaBKrvq8/4NiTytZi5CTCXBdBREWPjdafLaRD4AGPEG0VTI7xbp8CYHXyb//PlF9
	 su37ff87qlaCYpPkWNX5OC6L5Zy88PsbFclrJ0CUEHDK89DB7DeyjFVv4heNhhvGdbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825246;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=DJR9BN+EsbG0zikIphPqFxrP4PFyV/WKAovi+lE89fv7CiYOux0KZVQ6fKCwXxRjgLZR
	 XKbrOHWwuTkj2FzETLCZz7rsiocZnIFKyVW4vQVdeiarzJUf/JILETtKPbIwyLrpzKqhJ
	 eTyQtQQVpPbrN8c36DtzGyp5F+znrrggjz3jHGii5fp19H2D9cvxSC+y8BLaKHZiP5bff
	 u0b1X1GYaTchl8bJ86J/2yaXxLsQPVCruJM+QIjEcyfu9ZTXFSegGndsqFPzq73DNsS7o
	 7nNiuAEc3c/ziD+mZRpHNPygVqwLjHr3ObnzAhYmq9jkVOHMsbl0Dh0s4EnmKM4PJtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaDwyxtV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825246;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rbGmARHQqlptb8hCP4+87wC5HVKeUFDfe3vlrbhW94BEz0zKzyczFnKaowy0Egkn9
	 rBNnjDzqdUw5Rm0oq08yD/mN0oiJ2HLDFKbjKEm+84tyiN9TNzG9J7iDPdfYqLa+fC
	 sxPbMiQE/EVDghu0o9pPipSuXj1ucG2DL27PJ+v+fS0Xj7G+uAMKXPCbgEMkXYq36x
	 1iPlrcuUlkSLXksETbW2ykfDYocXAaON+ksaX35YYq50sB1W7p8fvYnNlhxpJjipVy
	 hbheYz9lMWOT6UrHhg70HUWIGl/U93bdjV2d4VjcUb1qgkYtl6z8DyvkAai235rPZo
	 y0LKOcvOR6F9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 036A280C35;
	Wed,  9 Dec 2026 14:07:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B3122BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E60C80C6F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ghhDagb1CW03 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:07:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC07480C35
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ZaDwyxtV
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC07480C35
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BE18960DF3;
 Wed,  9 Dec 2026 14:07:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37521F00A04;
 Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796825242;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ZaDwyxtVN0Evdaba7D1SKXddp4c4Sm+qlKPGr528WlbMEw1CB9EG2FJIwZFq73xpd
 bT6ydJ+cHLMop8MLwZTj4YPo0SjonMn/KwLN9a9W2HQW5gGL6szITxgvu6xptv6464
 gyD2imiXo387o/yMYlTJmyMrDaErFwtvMQ8ePoei5popiSGlVFE4JFn04qtxPD5J+f
 4qdfsuqmewikIeXNSKK6vo3Fep3EquQc2CMSl2o49F112rcAw4ocgo4YEJvpuchDhZ
 Dgx8T+MG7UCMBhU2Swo/TJ+IfcW02igJLsYctb7BwLori7z8ELZkJNeY/dIBpF3yo0
 O8q1d2clE9phw==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed
 mapping
Date: Wed, 09 Dec 2026 14:07:21 +0000
Message-ID: <179682524135.3307.16053977307174046577@kernel.org>
In-Reply-To: <179682498295.1750510.6111917676203606469@gmail.com>
References: <179682498295.1750510.6111917676203606469@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
