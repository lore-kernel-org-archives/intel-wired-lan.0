Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3E5606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0PPUXdpM;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=MHHkIlRX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E411607D4;
	Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfcq43UaqAIB; Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E185160A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916850;
	b=T+k/PGoV3bHFyErD4ZsYBdC8oqBsAK8sI0gAjIFKJ0xtRcLute/Ve3Ejz7Sragd9C85r
	 SgrFGpjDlLsqT2AOqgYnR7zILJWb6AwlODWizmQV+o+1syeqi4OxSYhGdeImiMWc6ldvg
	 Ce/KLyKgOL+dmWvThykLzz3naMvwuz4tdTfDxhfvKbK+jnb2FotM2fT2r84u949Cu+guM
	 BuWHDcHiVBcaeOvJG2WSO+hfE5BSbQgkMgU+ys51xTQeu4+GysbvoiAszvTjBuaPCNsKs
	 5/suTkiib6wISFZgxW9aXNhVV9c99oP79KF/RUdioC9KV0rB5DJbggSp/D756mRF1Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4GmE1wdRjGVoArUuiQ1KNAkH8bEMVNV++SVz1BENeTw=;
	b=kukHk/ygtQHNZwC/EWXidNqhzawR1+nDynWDerulFDiynbKre9vOqry99CbJL2GVGbQY
	 o2yJ+qWfdkQpniNeS76wS1MIF7EpeMFB1Nmc/Ermzw7HF3BPogKGJEUx8tz+vozE47DC0
	 fg0oW6DrtAqD2Ih1adY6OTnUPnSa7Dr8L+iMtnQLofYPJhMeqmGhWv7GrArYh6yApN0vR
	 2ECYe5qAlInFJ4NX/nN8ZWRQFg2EbZRq2TUa3gPJ9gcu+j2AfMyJVIQ3vWmhVjCLBkkIp
	 FXissXyXbDPjvcEhKAlgrshRZywyFuIE9yQXwfmjkpyL8xA5LEBK45GyZidKx8ha0Ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916849;
	bh=4GmE1wdRjGVoArUuiQ1KNAkH8bEMVNV++SVz1BENeTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0PPUXdpMvj6EvHucVnyFqkaYZfRflzI0cV08Riap3M8xyWPw1zXGMHBzkN57R1S8q
	 JNkiT7N7U6ebOFl64NAZNGXsqNmFG1Zuf4T9uk1lCzs0RKVSAxO6zwIburU/8u8bKK
	 qMSbjnEFdqZbSnh2Z7/NcLDA398riTCZD83crv0ubvPqPvJOuvMSsKUsjKPLCVutET
	 YPXj1T5DdptcE2mSmuf2o/nwHXDlqntSEvVpPF/QRdKqS2RIZeeJiWFqW70iwoZ0tH
	 sIWekak2ye2WL51lFZEL9sD81Z4OPTwTm9hofmU8IY7SSG0uc5d0FogFbJXt0dnesz
	 AVxwf8n7h1azQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E185160A58;
	Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AA7236A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8C73B81EFB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GcgautvLep71 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EFC4981EE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=195.10.208.51
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.51;
 helo=mout-b-206.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=MHHkIlRX
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EFC4981EE7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:06 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jlcF72VzzzNr;
 Thu, 10 Dec 2026 16:34:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916843;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4GmE1wdRjGVoArUuiQ1KNAkH8bEMVNV++SVz1BENeTw=;
 b=MHHkIlRXQ3AgNNrsZALn7oQGmHECMb04jYuX7seSjH+cBXhJ0Pw1FkyqWbovjBh5lCbm7o
 LJ1qzwvHaK8jrCjJimBhOq8YIy5Ma6LNOgpxMqH8sFVyEzmlhtzruwy4kpPfCrwyChZOhA
 /3eoNWDALkw6aL70YY5/Rcxz2BIn0ogLAgOudI+e4+KCGCM6V0UVvd1Ggpee6wIhCrN+tk
 kqWOUA/OJdtJSz0pIBygDusBWZCZ6+n4rajVVzFsbHnFIVG/GWBFJkqq7qnsIIm7dvw8Pu
 qCy7CpuVwhLI6Y3H27nc1ELNlHiRdBx8Ud+B6LYXlgDA9Q/jBPv3mHL7GPAxkA==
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
Subject: Re: [PATCH net v7 2/7] igb: don't touch rings that don't exist when
 disabling an XSK pool
Date: Thu, 10 Dec 2026 16:33:50 +0100
Message-ID: <20261210153355.1911412-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625984965.3146.15250464225643049078@kernel.org>
References: <20261202002317.3140591-3-antonio@mandelbit.com>
 <179625984965.3146.15250464225643049078@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcF72VzzzNr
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

> This is a pre-existing issue, but with this helper an Rx-only queue can
> now keep a zero-copy pool. How does igb_xsk_wakeup() handle such a queue?

Pre-existing; it will be fixed separately with the other XSK queue issues.

> This isn't a bug introduced by this patch, but these queue disables are
> posted MMIO writes that are never flushed or polled. Are synchronize_net()

Pre-existing; it will be fixed separately with the other XSK queue issues.

> This is a pre-existing issue, but since these blocks are being rewritten:
> does the "Rx/Tx share the same napi context" assumption hold when

Pre-existing; it will be fixed separately with the other XSK queue issues.

> This is a pre-existing issue rather than something introduced here. The
> new gate catches a missing ring, but not a ring that exists and has no
> resources.

Right, the resume patch later in the series covers it.

> Can this check, and the num_tx_queues check in igb_xsk_tx_ring(), change
> under a concurrent runtime resume?

Closed by the resume patch later in the series, as you say.

> This isn't a bug introduced by this patch, but look further down in
> igb_xsk_pool_disable():

Pre-existing; it will be fixed separately with the other XSK queue issues.
