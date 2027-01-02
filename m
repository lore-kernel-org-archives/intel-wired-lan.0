Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04B6606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 12:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9wwJCyOO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/UAoeTq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83CA36061F;
	Sat,  2 Jan 2027 12:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5FOJDn4EWUXz; Sat,  2 Jan 2027 12:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 197FB60613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798892491;
	b=D6qz3wzdVhXkFkqxyn5wLxjQnyIM1chxZxDY9DwX32uRPlZfpsFKIhQm73KSNtFhT0qT
	 I1QNuupp1JnuKIRCnwVYeKLnUM61n3tSytB9+GP50TRunSDrLhZBW3mxYcC3E+8K6MbV8
	 5SFak9CxzdT8owOwv5YZYKi458wbYEAKJaN7GaUf7nop+wbwrdAtkMhpyR2YgR6pvMY/J
	 c2bgh8AKc8tuC0PK97UwOQzpmDEfB3lzQcKGiQ0uQq4b7z6f9AsJH+jX3UaC6ku3SrUC+
	 IFMoD+ToMDDPFKlTSEx+V69MLb9pNMT+EChQGKbkbvrNPFht5/1KrFyVzir/uLpL/qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798892491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=GHla5qhaMf7ChAXo8ZcCoWo/MIUFdYmL/5B0yGct94zmA7xdPPkcZ82mwm3nGNeu/Slk
	 GRgjpkhtpYrc65mJvHilXdTt68DXzdjOvJAO53PW7D74ILgoiLY6JeW81rNvBNxPzsIFu
	 Jk/5b/X1N1GaT8+yO19NV7ExeFuPzv6fd1DZ2sJVt53FvpBvXaJHCFm3F/pLg1sSgZ3hC
	 P14o/b0EQdOLcfI0JQ8+ulJuoevURd0pBD2wcvWd/iXch2Y/jZmNmsBdKkpBkjYqsrZOG
	 hnogAg1zmaJZGec6rjU2+6FlbbxquS2Ax3qOtzQrCoCGjepOyNLsclNQ7waxXyyu8MQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798892491;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9wwJCyOOedDa6+ahK/l50VdfiyJmVOWHTTVeWK3h3rc1/B875Lex2EH53X2mAZjj2
	 /HnDOl+Zvq7rdoHCsWPsB/Wkf+h6QX5rWbDfPemeG0vpZH41K3FtKsB/ejMGRxKWgI
	 lIDualf28s68k//TjMhGITCpQHe6eT6EB8c8gb0EZDbZoPS7IdjfXqwayXu/jxghrS
	 IVelDGxxmlWPQhqI9PzrPDkrctq37qmOdlTY6aiplYQiYfqkH78MuODuzW+N5YUuvf
	 znvAQHnVMoRG4HWA8EoLulpmk46hdX0H0imBxhkF7LrPKksJG3zMAkq70z7oMj2ppa
	 eGWHQF39HyGRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 197FB60613;
	Sat,  2 Jan 2027 12:21:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D8D33D9
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:21:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1AEB04008D
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QgKOUX2wWqGC for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 12:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 62E5940073
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=F/UAoeTq
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62E5940073
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:21:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2C4A60E4D;
 Sat,  2 Jan 2027 12:21:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56611F000CA;
 Sat,  2 Jan 2027 12:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798892486;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=F/UAoeTqfyv2Dmj2u6qdBvzH/VL0laiVBsIDTbcxd9gevOmEfpozci2ObVpDVeLG8
 6dc/TWVz4sp69XMrximcvoE2HqAuxcP8hrPF0sboRRyMu6Fkob8Zw8URxKvyVittG/
 DQqxVBOMh5jKiHapOw9inaFfltXirH5lNfqqd3au2LI225neQZvhJfcPL8+OK6y1/s
 mjBhqR7oWIdWSunWKKv34I/7IK2Peh51mEPD3BHfPxvAz59dAPr08i077nuEQIOK/1
 bWy1HTPDZIZjaO4khMeVnsvFwjGQ2Fe9k406uX3jwMgto4cXKiYWa8GscuCmZGIPh2
 psiXoX3bR9sPw==
From: netdev-bot+sinfo@kernel.org
To: Shirong Zhao <shxzhaosr@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] i40e: validate DDP profile layout and section
 bounds
Date: Sat, 02 Jan 2027 12:21:25 +0000
Message-ID: <179889248548.3287.443892517639325285@kernel.org>
In-Reply-To: <179889216755.16.4099989161284151507@163.com>
References: <179870920765.26450.771106125160111900@163.com>
 <179889216755.16.4099989161284151507@163.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
