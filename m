Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF2C606A6A3
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bm4Nqh0S;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Tyz868Dm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 439B140F06;
	Wed, 16 Dec 2026 10:22:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GiEmySTzNu1y; Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 732B840F25
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416545;
	b=ngH4zVUkwOtoylBAgVx6fgqn+DObuB2jXUNAOn0+vzfs2juzpuCNNdlnZBQuOnqJ5904
	 hUulWG3xr7/oLQzcpKbfL+zrxEv50EyufMpPBhS3+fvJiv2gGxfrhP4ZfwD9ImahPZQ6p
	 6AESJCXSi1LX7DPlTc4kl2QlsoHMTPAbfM6aWTsj+kRmGMNd5k/rfOoAkcDdbAcNA1cQz
	 1+C4WjjyyO1nhyMn4sYofZa/GgX0HcggUcDyvQ5wMj+GlDr2h2rmq8iijC+CdlsE5qK4/
	 Wu54oSVapNi5XkHffrwfgqLO+eoV9DARm6D0DpUFvg9Do68XTSkHZabinHlRgwRvUtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416545;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ju1bcwv2G3rTXt8rmgYY6KR4Vis8zh/8XPm0B8wZ6vU=;
	b=pmU5hYfIM2OyiKhluMb0GNm8W2IPrmz693ow8PrdL8rW9yaeENKNo7avFo674EENzz9g
	 qnxf2Vn1jPtaVOhAGHaE0Fw1a1pw+PCzRMMx2AgJ/CU/iLpVqJezD8I+zDGer82AZ5Zq/
	 2Q37cr4KFhdi5vzSzyU9f5c4bOyEGF7a7rGqerorShPgLo4QNz5igBbElalyW1hU9O4ZF
	 wrcOywlAv/HVS/cRzqrJGZ6XMx8TaHk56s2Iglwg6r+UpLK9qn+tGgVxSxxpLb5lGCQpR
	 wz+0iz5fT/i/PPyowYIq6nOqQ61tzHuh72yEiaNnvJIJBdNK50PGMhGQoSLs0Zi94dg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416545;
	bh=ju1bcwv2G3rTXt8rmgYY6KR4Vis8zh/8XPm0B8wZ6vU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bm4Nqh0SVArl6syqizThEbq5bNTprr8rfhfcwD2FgKiaqeqjwbVLQw76xf2ZiGsM+
	 f8v0liYTeJZKG+kickwSDZxee8WL+9IZmnlb9Kp5Q2hahfqdhp1fBWgEsiDfKvo5Oi
	 JPr8YuJP2F3reLGEZk2jw/9ywcFSJZSTfSb/yEnObyKWn1VpE6jivbMgAj7s4tCDcm
	 fYSTkQz9PCIt84kpnj+EFxArvwCqz96DBFArFZLCAeI3A/3aEx2ioh8nrFLVEVBlMS
	 PsslGn6kJyJOZExcQ9Nii08c7LDACLkZVWLOqnVAbrwRNC9I17QUMbx+URRiN6PZLC
	 U/84WOCiqK1Ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 732B840F25;
	Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 974122FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8994460E3E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FR8cDiUNiWE9 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C0CE60DE0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.62
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.62;
 helo=mout-b-202.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=Tyz868Dm
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9C0CE60DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq92g0qBrzKmwG;
 Wed, 16 Dec 2026 11:22:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416539;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ju1bcwv2G3rTXt8rmgYY6KR4Vis8zh/8XPm0B8wZ6vU=;
 b=Tyz868DmkcjEBH/GQLzG1bh5t53lqoMIsBlTWAC1aZf24Ra7TG+2O1N6cXJXtl55krFHSn
 8uQU44Z+CoCRR1erPV+Ny1iqzdnZEo3FgUoBxORINiX9itrbdS4gCuPuDkHuDhLdbTT/J/
 fuWU0PFxtuACt54Fc8f0pEOOYRji9l5plydTsa3z+XBR9jn10qhOwmHAHdDRcspqdjv/y8
 fepuYdo5n7uDb3cEKVIa1pxgvPcbUxKzMZ7c9S+X9EnL3rajnlGd7iLroIrg6sK5iw5Xgk
 YBjsoIHf5VPEVRB41JKGFx2vuulm5SaGD7SExcJ0cW3yZM0Da6CkzeZhWC61PA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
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
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from
 runtime suspend
Date: Wed, 16 Dec 2026 11:21:55 +0100
Message-ID: <20261216102200.2576340-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726491883.3136.7682180599729390562@kernel.org>
References: <20261210153450.1913294-4-antonio@mandelbit.com>
 <179726491883.3136.7682180599729390562@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92g0qBrzKmwG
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

> Can the queue count update be lost if __IGB_DOWN is set when this work
> runs?

Right. In v9 the work item checks whether resuming worked and for
q_vectors instead of __IGB_DOWN, so the counts are still set during PCI
error recovery.

> What state is the device left in if this netif_set_real_num_queues() call
> fails?

That needs an allocation failure while raising the counts after an
earlier fallback; I've left it logged.

> Does runtime resume still hit an RTNL assertion here?

Yes, since dfaf57ef99cf (7.3), which the 6.18 kernel I tested on didn't
have. In v9 the assertion moves from igb_write_rss_key() to the place
in igb_set_rxfh() where the key changes; reproduced and checked with the
RSS key commits backported.
