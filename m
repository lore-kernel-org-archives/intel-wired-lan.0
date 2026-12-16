Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14771606A69B
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AvL3ael2;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAF0140F40;
	Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ReXPhfTpDGYz; Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7649440F12
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416541;
	b=BC3OKp5WTfVqo3nLxIGO31/VdhJQ0QcToYOocgbO0PzvqYEheuRUfjKNE6lOLKWh/wLb
	 rxIoLpIzO3VJcttxU5thTvoKb9MfPiXhdzmi+4eupuLa6F2u68ZngRaJWUC1OG+txNk49
	 E5tLdysLaESbUkWIgU6xs+BBauwCcgkkLd3wEbbQydla2YxZXbbaAUHuetgg8XtfsVD+S
	 urK3u/+Sqn38qgSusFgs+9gV6Ds2xbmMBLYJ+bmT65319sG9GtI7RecZ6FDiqojXItB/F
	 eqoqMbstL91Kj1fp7mkHFR7vgN2fcwClvJ0QTXkl2QoiVIdeq1SHwccsvsMhUteZ2QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416541;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
	b=gwYvM9S0bCgsv6jQ4J7KOk0Ow247TeOilXPs03gubeI6D9XaVtqtUyBxC0xG6CG3uZTJ
	 oT/tjJOpIVxTKCIOU843zpwXi1/8isXVp20Cibw1LgoAt4VRvAPRPNFW4XcaMHG2F3hqX
	 QS3WliaQjBjo9h95wuMg1A88nXC1EOhlG4nvjzvdmjtwUzypvSq/U2w+g1hHOxAeNe9Sq
	 c1x28nESookcJaUJ+FF1nlfPkArRE/YnZcfR43uSZRah+uOaM5Y5IowzsI/3iWXVEC1Ex
	 MLc3ywducP2gsQBfG7XsJOcrBmMcS+aOizSbsa1o8s7pc2Ad4vrPyR057NQ/Egj83bg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416541;
	bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AvL3ael28pwCxGhemzf89MJYObfR6HAW3XfFo8AUeDnsrJj/uZ8LenrmQAF9zguYV
	 dwZLmDzH91oInC/egHtoW6vnCiFAjimB7zKSJbTmKgPBOiEzXya5jIwhG80fHVScIp
	 uGAGxzkyroJDqM1mXOzqTy4ND5/TrAvu8Pf5Gu8O6c/LdyAaHzXNxEr8pavKmY9dJK
	 aiEabIBch2WjrnsjcHflr4w6+PGOjKzhOAbunfqdqmXlAqWE8nA9mpQQIXxPoLC09S
	 aM4YHXGGOCMVe/GuQLi2zo4P4t09YFSIMjRW6yOoS9gc6s7ebc+zKls2t5sFprmn/n
	 som/uEw445T4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7649440F12;
	Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F12FE111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D7A7840F06
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D0ge95ZBYORT for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4D4040F12
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.10.208.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.42;
 helo=mout-b-112.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E4D4040F12
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jq92c0s0Bz5wNb;
 Wed, 16 Dec 2026 11:22:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416536;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
 b=eYVQwnIv1QThwFHh6LGKh9Devin4JlG/vWXPescH7RiHRPfYcN6hpXBCpV99xsm1teenbP
 b+pl4hl4WODmCY7LbQw0e6psE4xuYHB9v8t0H7usFXg3xbsyJwIHt/qsAxFe8dYxKEs8/Y
 YFrBsSQxZ8o4jfNyqcYrVrMZsJMnmEFBM2WX+YM6KwyjmudzabGMJBknB4l1eJfPggftq4
 o+UvlX6XTwAWGLx2egzKmKPobTlZXP8A5FaGygPvnO5Q45PJa3+yiSNCF3TVGu8qodLN6o
 gBV+IlfPQE7DC/+POWO8Lr+bGzMCxDU++I+nfDEYUGdZ56c1U3PNsiYWsJvGeQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from
 runtime suspend
Date: Wed, 16 Dec 2026 11:21:54 +0100
Message-ID: <20261216102200.2576340-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263834@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-4-antonio@mandelbit.com>
 <sashiko-outbox-263834@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92c0s0Bz5wNb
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does this path still trigger ASSERT_RTNL() in igb_write_rss_key() during
> an asynchronous runtime resume?

Yes; fixed in v9.
