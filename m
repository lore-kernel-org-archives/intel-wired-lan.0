Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5986A606A336
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 20:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=q44aFTJq;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xsOc28XM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 377E36061D;
	Sun, 20 Dec 2026 20:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1WTZTb56OPVk; Sun, 20 Dec 2026 20:27:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F077860623
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797798427;
	b=qvJCbEIyQjOiO7z7YRYst4AV1pptYo8vltMc2oZJ9Lu1VgR3i4p8eTEsix8hB9LWRfBy
	 7VjTyGqPg2QQ1oMi+G+nF1LGOO0+ZkMO4IPyufEFY/zjeiCv0cRAQS+WIW5Lh0kxhEw5y
	 nwiywqPfkb1xPsOehlqoN+r1EYQzKphmUTfzcx34chzP4Sn01svz93lx0CfZ+X20ULXEh
	 /i8IHcRFEdZFneT9MOW1Bq4jW9zKwEtSKEbBCobOk8y0Ks6WF+SgsX1YjV7koz3/FkMpT
	 1n2r8FVqsD96bgRlCT95shbaF+P/esTYJyxc+CcOeAOFK0/AVBo1S1QDrPQsXTqv0mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797798427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3+zlnTVfCOPQZszZ6bS++JVLcKOnMdGF24FAgF2XELU=;
	b=oyXv21w6woPpnQ08EVmtXvXktdaZObyZ9Un9pFKTYdcbyrT73GHW9zooaBab8TsoeyuT
	 MjR9rzzOuN0Ds66giXXy8XzlONi3y0ORT21wN6ebMGlvJTSp144uBEnblra8Ds2kkiInf
	 T4gT2xXcpnChRPFBjfjpmpf9Zff7jrrO3ivJ+u/iY+BPKq0NHh6ZZwTJfXLjxTlBMdPZL
	 UZQy70FYjihnJe0u8LfbI3hobM6nJwvHaY08xSVtZV17EConYj4aF7ahtQBLyOPEVZMDf
	 o4kgxJr0E0pSUWJU+sUFWxLvZXP+G+TNLaO9cJUjKcItSW2Yd15fPIQwIYvK3fVUNjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797798427;
	bh=3+zlnTVfCOPQZszZ6bS++JVLcKOnMdGF24FAgF2XELU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q44aFTJq8v4db2AiREOObZA5koxqiMlEJR6QAcY1gRi0MTDoOWSMxOBFE4WO6V5cs
	 91OhRLCn5lXWbyoyoRirlp3A9grOjCNzZEpIh4ut05x4f4VqTcSRdy6zLIIwadeZ2n
	 2Vk3zCGTdLUs4wesCQtcJvB4Gvzpa1kAiZ06G0Df4iyRZlErTkYf842AqWaZvSxtpB
	 VDp+OzJsWFmrKDZi0EUu8erkJLGwAh2053qCQHYmEX5BbfIT0SIZxFzI86HCYw7iUu
	 4S2LtQej0a5Syhvo80HoPH8Q/7MCJibX9ByjqgrxtOcww1vKiOm0DH4xtJa8N/LiNJ
	 FHm9FElvtHXkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F077860623;
	Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E07F2A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E80840637
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LSdJbZU_Dpqe for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 20:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC2CD40636
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::206"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::206; helo=mout-b-206.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=xsOc28XM
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org
 [IPv6:2001:67c:2050:102:465::206])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC2CD40636
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:02 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jstGW2QsTzMW;
 Sun, 20 Dec 2026 21:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797798419;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3+zlnTVfCOPQZszZ6bS++JVLcKOnMdGF24FAgF2XELU=;
 b=xsOc28XMHJ+wQ+NKW7dU++MMsrHO/35LGbXF9yzQJxom5bNxbZO4ooSWa1oVpBldI+lzyc
 ldUL2h+V1Gw+DQ+qoizna0nBPoJnn5/6/+zlXMMdaB4P6sCWv9TEBX3uhi9uSUlm0YGI1h
 IeXhaL6JILf+kvqAyMv8Q8ocuMubYShcJ0ZxhCGHxMgCbtj2+2y8Y+SiTX9BvtXDw8CTow
 v1O6kooSy7lLMGI3KO80/6St/jRhjnMJ2YiuvIDIfgWL638JjU9enOGHK76Y8p7IOGD+Fx
 vYCQNr9FdqcRltFJXC00kmtpWPC1gj3B+IDufeINSjw2qU8xLqOkVyrkhqr/jQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v10 3/5] igb: fix RTNL assertions when resuming from
 runtime suspend
Date: Sun, 20 Dec 2026 21:26:51 +0100
Message-ID: <20261220202653.114253-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278094@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-4-antonio@mandelbit.com>
 <sashiko-outbox-278094@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jstGW2QsTzMW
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

> Can igb_rtnl_resume_task() race with system sleep resume on
> adapter->num_q_vectors, adapter->num_tx_queues, and adapter->num_rx_queues?

Right, v11 cancels the work item in __igb_shutdown() for a system
suspend or shutdown, as a system resume sets up the queues itself.

> Does skipping igb_set_queue_napi() during runtime resume permanently break
> AF_XDP busy polling when an AF_XDP socket is bound on a runtime-suspended
> interface?

Right, reproduced: the socket got NAPI id 0. In v11 igb_xdp() sets the
queue counts and links the NAPIs itself after resuming the device, with
RTNL held, so xsk_bind() finds them for a zero-copy socket.
