Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3427C606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 14:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7xEU418O;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FDh2u4mz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 090B540CC8;
	Thu, 17 Dec 2026 14:04:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7GgKtda2xrxA; Thu, 17 Dec 2026 14:04:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7456040CBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797516282;
	b=c65ImFJOvyDjqJrcKzWVdJp7ShP8uGkAs0c8XO2e9T/SXB59gQCgkjSzLg+lzAIvROFz
	 Ohs5u+gMxWKSXn6UpjVsgJBwTSBroKVyzHqHCXbxAAb6h7V57/uy4539FQLyNzv11hANq
	 +PeFMSuzWoFHNOtP7HH2UOPi60EIanK3AWXlzW07BaYoW/TFRPWl5YQbsaS1fNMFje8eq
	 aca0KB52f6/RkY17EAZ6nFaPp10oZyAJP+UQ821h5CFGr0ietzmNWeDl6OQZQPo9tiyLH
	 cQx4ThF5KYny5jtnXjNNUyJzONmbV2hc/7qEdEhVRTxR9XXHVYIKjAQKzOSlj73kHmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Sq5j9bbw0xbXm61zE3XPfvkP6zoO7WtUX+H3RDREQOE=;
	b=srxPciWOPKx3elsjchKxRRjrEx2yc1pMpltQCybZhX6vYNOaU34UeftFHGrEAqNI9/pJ
	 LF9kNKFqX59rO9JQL/OKs66g4Uphb56JzJ4tT1LP5FKRlMavMIXmBkhSLPpZ67aFQu0em
	 3OmzzmP9p3Yvn7atVS5PCDOOUw8WPuTZJmvyYVXtUTHOfEoW6E/pExrepyeVKRHrin6i0
	 kErHg5HgdD+5IjtLCz/RA4XkfgKHknE4PpSq7TrcO+WDASitXw4LNZGwE0QoUqY58d/+3
	 srZIVTeHWq9Mo4EPPZ48QfGFrgndSKImL7IO80XVknefQq73gGaG37KSRLBWR3ASYsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797516282;
	bh=Sq5j9bbw0xbXm61zE3XPfvkP6zoO7WtUX+H3RDREQOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7xEU418OlH0GZmTY/4W/7lnhpeEBylvwUtcSifsYvzHHbkBC9uo07MEd5yCDPxrWd
	 ET3+sZ+Kj5WgWrwzGLutKLYMOw6CtKj2B9lK3h3OeVWpXfDGegaX745wDrB/cbqzt8
	 1Pa3f/pDSvbft7BmUMO5boTOmTTc++sYkNy02IYcvE2pBXbyLFMjJL7VkzwOqo/2DK
	 FEIxfQNNtY/HZ3Xuy2dlTy+o01G6woTk1MVS/v9OfUdpcgK+VndXxveOmUun23lMQY
	 LKDKynoiRaLhu740PCb6vUEEfP0Pjkfk+ZYvcq4hNMFtJ6F8uwpN/mA07zexICCXSn
	 JM5LGeTK78uvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7456040CBA;
	Thu, 17 Dec 2026 14:04:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D8BDD105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:04:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CAA3C60F36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:04:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KzV-3A8bJFBm for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 14:04:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3CBC460F2C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.55;
 helo=mout-b-110.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=FDh2u4mz
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3CBC460F2C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:04:38 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jqswf5K6LzNlMK;
 Thu, 17 Dec 2026 15:04:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797516274;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Sq5j9bbw0xbXm61zE3XPfvkP6zoO7WtUX+H3RDREQOE=;
 b=FDh2u4mzlXpRKzLCRJCSpaoOu7ZahG/klJLNOfNsiccwNHX0OQIq1zQzYw27Kl9kubPO9f
 VNSkQYv4Y1rCqTB1x/vaL0VkcRvj6sXYIKT1I6So5sVad8FBScOQEe2mtQv4hS8DaBgBVM
 TaGUgwdyCyf95hcK+TCyObhpJBlpU8+d2Ina/7g250ch014N8qWfWE+9XdXVNHVE1lJQVL
 fhNRkTmfvqai0KYls/VyHkrY++4BYteJjPn2wqdHLpmikDq6csbEDHhx0d7Gd8+/8ZAf7u
 4iAAR/A6upqfj+2H9hty2kwq8RoKMmDf1w9S1NNY/+vaBmlAecE8yui55W7nPQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::102 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from
 runtime suspend
Date: Thu, 17 Dec 2026 15:04:27 +0100
Message-ID: <20261217140428.2215580-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-275042@kernel.org>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-5-antonio@mandelbit.com>
 <sashiko-outbox-275042@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqswf5K6LzNlMK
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can igb_link_queue_napis() leave dangling rxq->napi and txq->napi pointers
> when __IGB_DOWN is set?

Right, fixed in v10 as you suggest: the counts are still set, but the
queues are only linked to the NAPIs if __IGB_DOWN is clear.

pw-bot: cr
