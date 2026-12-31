Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7B0606A687
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 09:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Kgx/5wJR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apWckaaR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E537405B9;
	Thu, 31 Dec 2026 09:36:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bb6xEH75iE7e; Thu, 31 Dec 2026 09:36:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8696D405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798709790;
	b=chezjzgHeyN5/CPpRoUj5xSwW67Wbhkh8FjO7g6GHw139ZrdlVUzzjOGF68KLjq1qTSI
	 6RmEf5tAUnqiYKf4Ef6JzSip65W/RgMDv8xXK9cjLJbX3YtyZ75je8zXqq7VZI9+atfuS
	 fMLj9uraoEQexBuEg4RQuBsy/Zt5TBdkhLPmrfsmc0iq4Z6C0+dK4w6unXax09GtfD4MM
	 Fg4UmUVrWr5dFsCNY1VX7SM0H1lQYwzxcUhbnQZ74K4J4S/RAT0riNFIiwW6KIen8VMBd
	 OWS47OYPBtSTpU85c5jMYY9t1ctW6F1Tc7Aa+Njg3fJBcesXoSrU/BgXttxEnrrsEQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798709790;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Xx3SxSt8Hb8PWqrRJQE3xD9idfJ1uiqzVymVsciuan9aupu72NGZVRbDvlH07U5fCwOY
	 q99McdSeUGSOacvlXSN/LQUqkreO4U2GcR6Pbcu2GLYd7AcAJI6EPE1vDGT6VxvS1ESfy
	 EuZ07ZnzsE7T8khfYbGLrqBlCkau44mmbuJkGygBAJzVcydfxd6xG4oQizUhWQ/DzEWBB
	 9sZzdAYdo+Mmjl/xMbSlVJDJ/rSdMG2SaI5w5JFqSdgmSP8u2/Ki/lPfb0CYGk9EfNkTk
	 6mw+oWRxfBPNQE2sK3LmNS3scxFu3Y+S3Lu13HfJ2KStcEnbIi2WQVTIrpfVB3gf4pQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apWckaaR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798709790;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Kgx/5wJRcSzTnqnMnOsTEa6p//Krjo3kVj4EguJnayBhDUpkU/cSEjPH0BSNj6WSe
	 UVzc5oC2OE1LanukUhvlVEanOA0/3p8a16XQXDrw+33onVYys3pkFOllhQymDBVQ+D
	 RO85YZS66SpF6lx/2xc6YWp9eEJpSEBa10EIVsAxFBKBLxloapZVAmph7Omg3Ha9sa
	 5bVtkXppjFPZ/t6gzoLTGddZ2PSqp59Q93hTK+bj6x+qzhAdM30Zo7fgXhmbO9eMYH
	 kHtAz1ekVvbOJC53kzKCMs1V24Mja51VYbKBn6JtnuhVW5eVEneQ7De1CyFqvNnt5J
	 KEMwrEP2Uq69A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8696D405E2;
	Thu, 31 Dec 2026 09:36:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C5793F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:36:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2D987405E2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:36:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mCCn6TMR7lBy for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:36:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7FFE4405B9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=apWckaaR
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7FFE4405B9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:36:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1835A61834;
 Thu, 31 Dec 2026 09:36:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C131F000DB;
 Thu, 31 Dec 2026 09:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798709786;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=apWckaaRpAWrPqTBiRxmV2etxeSqcUD0WuICXXlcyQRRkLdTofa3E3TIFeFnLGnEa
 VUJXxpobcgUrrqHRw89cdAtiYiWcYBxsCKvhjezq/aBlW3mYtNAg2ZuoKoVRLxXml9
 N7rSURMBJWmxzxt+qY8MIXAzgn9ZeIkmPTPSakEcrcKJd0P7BsmR7VyTAzWB2EwWgo
 YFFD6C2G1g0eTmUOnbJ23N6ehUSEgQbxAAjR2bEjiAUsStZ+srFvNZdt0YDSFhwV3d
 zMK8S87wSibp79ienZCa5EAefFWeCBxPoW6cnBQj6bnnyZjg2lNe794GSeZlx8L/Vy
 CvSVVElaMysxw==
From: netdev-bot+sinfo@kernel.org
To: Dan Carpenter <dan@pereq.eu>
Cc: Faizal Rahim <faizal.abdul.rahim@linux.intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Chwee-Lin Choong <chwee.lin.choong@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] igc: fix double free in igc_xmit_frame_ring()
Date: Thu, 31 Dec 2026 09:36:25 +0000
Message-ID: <179870978542.3287.367219744601913448@kernel.org>
In-Reply-To: <azYhe4Qu2S9IWgFA@stanley.mountain>
References: <azYhe4Qu2S9IWgFA@stanley.mountain>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
