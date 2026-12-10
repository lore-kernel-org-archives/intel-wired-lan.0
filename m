Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1654F606A690
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XvpJIwqd;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lEj/pvVe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBB2240AB5;
	Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfwmSmksVjFj; Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2391640AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916849;
	b=fFU89guO74cDGknU2IuGvayfN58bKQbmBV6zfg39fNQSX9Ns3tMKDSZQZUAXxGAdXvNP
	 sPZa0fphBgPt/ZLAzuybCvrfl4cLNe91ua0b6vY11oEO+o6p6aBUlduzELlOClohlOJH1
	 uMg5HaqWSTsSOT7nq7TyXCet9CrUvsgTOVgnUsjZMfwlDP3ZOTXcXlX5cJ9dOBoFWW6eU
	 YWwuAqN0D5hNgc9Tdu/jubLpSfz9Q1XWmP5P2+PhJOwwIO7cQnhgqNj9p+k0HkWX6+qO9
	 aRZC94+Ap1cQV0Uxgr29XXUlKZht+o9kW73nWAYXX3bDCAq8JWF+D+zodItmEVA6Trg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nH4kln9QVkNAHlZNmQotmyyLBcTJs+e1l2uJi/lZca0=;
	b=DKxn14Wpnb9OkcwD7B3DoIoRQGjBOtEIoeiD5Zh25aW3ntQjvtta5IIyYeTmTJz/iQ6V
	 yDeLqV8YrO6G7WlP0hh8xGh+kZc8XShXaB95IH6AitvDBk1S21/eAa6Z1aChQDhlRDD3h
	 Qjw9ybuU8o61tFgVcyABFtagntMec7NuIITU95hLMnyxRT4YQlfiQkM4IsyzCT0yY9WSl
	 rOuiKMDEqZmv84iiwpQJ6fpUEu3tzbeu4141d4XPZ9B3QPL8IzRlBBEXUgfdz4uTV7xpt
	 164kKgn+8CtUujxXXnbLCymoHo9Gzgvl6Hx2amw3gUqvyNuJGbQ9JVMSxvSBKqo1vXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916849;
	bh=nH4kln9QVkNAHlZNmQotmyyLBcTJs+e1l2uJi/lZca0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XvpJIwqdtNaIvj+hTPV4NeF44GlogzifC5LC9Czb995+cKyOWmMAlSG47sYDkdqYm
	 iEx18MKFMm1joh+3lgBDvum/7e/VkWIBGqGtBOc2OimafFIfdQ457oG7v7NP2KwdAL
	 FEf/wNA82LHSHalqoxqKh4gTSacSeLeuvaMEx3nqwBpQEJlaFwpCxnc9pgaSKkLRrW
	 WYGHnQVDtBMS8R5FDNIp+Rmz4NUXTOzuOGzMmpfrXrfBytDISAVGmbwwRP5M/yo3IB
	 rLlPr29rVfWzbskbpYc0fujzBsVOHM9D+I6079/g5mz+r5DqBYwe3Q0i4LylaME+97
	 LY5TsssxCITQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2391640AFD;
	Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A7FA478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 200CF400E4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VHhBN9aIWFqj for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 70E8D400C4
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=195.10.208.40
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.40;
 helo=mout-b-210.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=lEj/pvVe
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 70E8D400C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:05 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jlcF54nV5zFpYN;
 Thu, 10 Dec 2026 16:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916841;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nH4kln9QVkNAHlZNmQotmyyLBcTJs+e1l2uJi/lZca0=;
 b=lEj/pvVekxR8fm8adpzE7WC9yM370TEPjE0E0QJBUZORm7KXmLzOl3FRPsJmS8nqE52sVT
 AP8yB/X//Oh0Mq/CKJnP1Fge2KnA5h3q5az8Oj/OioPh4Pa92Gki7oCWwqt7l6aOoQeZW7
 R/mK/T8qSQUpxtso/7Q/DVLPRc+aNvvf5y1S0y2FZQTjJDwtm7L4E5FvnqJl7AS0RJJIxw
 Va8hYCIvwHeguoQeSFZsaf/ePrJA1/S5cqlvqeg5QGW7Ij05PyBDS/xz2ZEnvsaeZcpN+Y
 wxB+FmOA8HDcNWTPscPUAoGwzMGmpLdUfVHlIjrXgbiuBOxqoEpanobSwXXpfQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v7 1/7] igb: don't wait for RTNL when runtime
 suspending
Date: Thu, 10 Dec 2026 16:33:49 +0100
Message-ID: <20261210153355.1911412-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625984756.3146.12429470298021311101@kernel.org>
References: <20261202002317.3140591-2-antonio@mandelbit.com>
 <179625984756.3146.12429470298021311101@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcF54nV5zFpYN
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

> This isn't a bug, but struct igb_adapter has this comment further down:

Moved to the bottom in v8, with the other work item.

> This is a pre-existing issue in a sibling driver, not something
> introduced by this patch. Does igc have the same RTNL vs RPM_SUSPENDING

Yes, igc's fixes will be sent separately, once they have been tested on
igc hardware.
