Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8F6606A6A8
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wGbs8T1T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gcv8CTN5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B7384043C;
	Wed,  9 Dec 2026 15:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ymgaqE4mwu9Q; Wed,  9 Dec 2026 15:20:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A5C040511
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796829622;
	b=i/TOKp3cjU0OyP7qDJHFO06aDhQPrwzfLXZnb/R1oS/l/GjyoEShe0RYRLfNESP7IMTQ
	 vBigxgmhvfvGawM9+Wb/fq+k7lrLjhD/sW/1aXrZH21h6wGj6Hs3n4aUb9AFT84ItrIBQ
	 qUnyqoEEjsxIaOzLbb3Xh4v3ZfQF5yMs/kw+Ylp/A51YML6iHlWEU6om6U4YC2g6ke7Yi
	 MJFFSMKb+B7Mdv0kCmY3YZZWz8jVZkB7URlwRrq0okQcDI73lEODFG7cFIoxklYu0HaJN
	 iBiL0xz4gyIYX4NNA5RdgyeIAJUashmilIXpCYF8CLBkLY6Y91++tVOFIi1c5vxOGpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=myLpGWK6+WXqY1XztPHt30sAV8vcZf0t5TLi5yeqTOM=;
	b=eRZEbe/rPwxWliOQa85q8309qO9fcYEtD76mGBAEAa+KEsWKvswyLHF9AWZlcVnbaiBl
	 ftRA2pc0zkUsT85cG1Rd60k29vviF1MgczvwUqmnMyxnrkN55O98fTs44ocDDBKS3mXvN
	 wrYhqh55DsczUG3TROuyl+YD6faBBdoM3sGIr8gcdEPBPAM6ISOcjqAzLf1aixe6NYjc2
	 kISwONGxJRVG9Sp5t9qB7m/UF3zXBnePcvnBuyBNxuX+IMy4ZF/FMB80GLOxlRcGH8h4r
	 cPhky08kSBz5pW5iO4wKRSyB8aEgQ/2Vv+tVLt3R1sBg8A1b3tyhKxpjraOJTWhVyhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796829622;
	bh=myLpGWK6+WXqY1XztPHt30sAV8vcZf0t5TLi5yeqTOM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=wGbs8T1TR9zAEydwofEpYedi6lMb4gFVQ4W5vuVKtMq1TYMZc4mtG0ICiwYDa7wMI
	 r6ozPzimdQpq8Isv2cjko8XLJW9fazKNdqQ5gHp+2p06Ju8wBq0/V/cUWdJAUCKeLA
	 f2nrk724P7YUsEmTrVNEdxxIBi/cZHQpdRM5n2yTPq7p/c2mLsts6b6M+jimEtzQBB
	 ys3bEZhqN145AbC7Arw8YnLTjC0xf0qN/xfi+52IPSfDUZPLIJqdqZNQHGdM+jdQIZ
	 SPZ3AOAKalHWJbkOGvX1qnyCjfxiyiKW6bjx0o+VMIUdfW+kC+hXGMwoVa6iYKOb5O
	 FPh9a8UszPdcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A5C040511;
	Wed,  9 Dec 2026 15:20:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11712372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:20:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0356E80F2F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:20:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5fwkrCP9_xob for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:20:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C7EF80CAF
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Gcv8CTN5
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1C7EF80CAF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:20:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB5CE42E6C;
 Wed,  9 Dec 2026 15:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B918E1F0092B;
 Wed,  9 Dec 2026 15:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796829618;
 bh=myLpGWK6+WXqY1XztPHt30sAV8vcZf0t5TLi5yeqTOM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Gcv8CTN50Ry3toWzUDJx+y2zs1ruZ/2dkSXFds55yUDjUzD0pFtkz+8nui1S3iIp5
 M5I0xmJ6sEbxoYXcrKPG8jf50uyaaAhT3rgA6GFuxO51BZpiFzu1zlKYIP+wPEtp08
 8OZPepwcX8SgwNQqsRp12L1TqQW+gfIcZLCjYVP9JRUDlTaxFK3orw5f1zxLgkqsqE
 zdboBJXynJG+vshzFZXTIvvbhC/FNCEimaCAT4UUQjw3mNWORh7aX62zm+xsxAi+Me
 xmlpN8obY+d3TyRFdUBuW3PfrRbgJioin3lxO87yBF2ocBkMvSEUNj/Qb3P7pGx1x0
 TvNhdMNL67vFA==
Message-ID: <sashiko-outbox-259029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next 2/2] igb: report the requested pause settings
 when pause autoneg is on
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208151945.33686-3-maxime.chevallier@bootlin.com>
References: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
 <20261208151945.33686-3-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:20:18 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: inverted pause advertisement mapping in commit message
  example
--

commit b1fe9a398134646743a45e12a417aa1ab3285658
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

igb: report the requested pause settings when pause autoneg is on

This commit updates igb_get_pauseparam() to report hw->fc.requested_mode
instead of hw->fc.current_mode when flow control autonegotiation is
enabled.

>  - locally, user asks pause RX on TX on, autoneg on
>  - We advertise Pause + Asym
>  - The peer advertises Asym
>  - We resolve to "rx on tx off"
>
>  - User changes pause settings to RX on TX off
>  -> this is what the HW already uses, we skip the reconfiguration, where
>     we should actually have reconfigured as we need to update our
>     advertisement to "Pause" only.

[Severity: Low]
Are the Pause and Pause + Asym advertisements swapped in this example?

In igb_get_link_ksettings() and igb_phy_setup_autoneg() (following IEEE
802.3), e1000_fc_full (RX on, TX on) advertises Pause only, while
e1000_fc_rx_pause (RX on, TX off) advertises Pause + Asym.  Changing from
RX on TX on to RX on TX off therefore updates the advertisement from
Pause to Pause + Asym, not the other way around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208151945.3368=
6-1-maxime.chevallier@bootlin.com?part=3D2
