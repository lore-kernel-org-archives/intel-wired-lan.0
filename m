Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E7D606A325
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zUoIHwCQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgxZNNg3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F1D460A9C;
	Thu, 10 Dec 2026 15:23:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZlNmMdlRmTeI; Thu, 10 Dec 2026 15:23:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED7EE60616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916210;
	b=Jd92mP5VfwxRIaoLTsSYWX/kDj72VTHd7Y2XOeGmc86H/zCPfybGX5L+nnLodC168+51
	 BEuRlHJ4JI1+bWnIGzWXf0ByXbhBgNb0agelVHpDXwEfQ6VkromlXoWR3WQchbbjK5Elv
	 yVTYXgn2+Cq7djTqjjOKAyavjpm3uy2xmfousHlfS4lOhP3x/Iqif7XRExPBAthWOXmxX
	 n540C9fnGj15Ac1FFYOLi2Aa04m/eITdUtTmvCg61G/6NnukupSfQjz8+1Pt8UoxMwpiN
	 zdKghnAFQ8JfwAMe+7Dm3e4nB4BV+KNLD+ghwdoJrMMvxUODQ6ORH3J+wu8Hbkc4Wkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=PA1R6nZx7mFhUQcpvXf0M8ObnDwX80tlcbuY1A8l601+pH7L/DUWnJp6Ltoh95rBrdS8
	 JLPZr7ECHAwltKyCL59g8PEKAkveq53LHzUWQ+d3TqecNvoeUp6Pt33hODQ1xif3a5iVX
	 3c0o9hpTZeaVBTu2h97lNd9jdW4nlt7tPL9I1V/uvEho8FXkwnO5nSZGLzZUMHIYH0/Ve
	 QWxtCvF8XvUB84tTEOq4tp51Ub+8i2IHMBe4/QKNv4++f1YJPx92p/U/LqHHroAwApZvW
	 rWuqhyMbYRgWQZIwDJXJ8CMlp/I3yb01tGgg5IYiXL5RZPPa0uBXqceyGTv+vHnbkIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgxZNNg3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916210;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUoIHwCQzq1gQhSeXokZgCgmH+xB3cagKFY5K8vOAlz2gMPrHHaclPCV6hwEG74gX
	 b62Zm/vlDezH+ii4XoMS+d5IFnuzaLsg2ozRXvKcnND3HDgQwXC8pJVDhGUOcl1+Ht
	 uGCzhmvjXRW7IAoTDilTa+k+5rwV49uKVT+FU4iApJreWXpk56gAAnie6/yQ0bN3RK
	 16qa9P5koIujqtWVn2JJe04TNOH6z+24MdgupmWVbko5+oOaslVkGwilzIv6NP6V6C
	 aFcoDl7defbTizziSIGmEPfAlHFTUs3kv/fVWf64SKVzucyBHhegbb0rZ9o3kVRSiS
	 XHeEkLP6eOUJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED7EE60616;
	Thu, 10 Dec 2026 15:23:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 932CA317
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:23:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79988605D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:23:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id scThAClzEJmF for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:23:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C17B660616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hgxZNNg3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C17B660616
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:23:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A81962E24;
 Thu, 10 Dec 2026 15:23:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9A61F0092B;
 Thu, 10 Dec 2026 15:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796916204;
 bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hgxZNNg3kdhL0loWMBStdAyLOqspUEo2oegXL+FxxuVf/oD2FvsE2bhu/ArMwJw2W
 DeNV0tKA/fKz81lqNBGwRieeE9kwMVX+HFvm9mchM1aT2WoTpIND0n2bKRUsRPv+17
 tUHPw7a216tBZ4nbHNvkJ8dDKWflTTaOihy2S/B7PHuu8sgiX85lVb+KHGdqRw6NLN
 uWwTNTJTHp9TaSRYlh0AIBjaC88KTDkY4VxeKONOWsot7iVIoArImJ1qBkc4RDnCU2
 hfhE2AjdzDAL3RPXFjhCFI/FYeh6R+oVy15vqRUpM7nDXx6LmW7kxNCONBNzHze0el
 TMT0UPJo9Q7ng==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alice.michael@intel.com,
 piotr.marczak@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] i40e: Fix potential VSI array leak during recovery
 setup
Date: Thu, 10 Dec 2026 15:23:23 +0000
Message-ID: <179691620306.3307.8227071228187050775@kernel.org>
In-Reply-To: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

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
