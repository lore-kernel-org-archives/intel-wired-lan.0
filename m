Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA9E606A323
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 00:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yPjZpl6f;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lSC2ixnG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 690A26079A;
	Wed,  2 Dec 2026 00:21:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NPGRt5c0Wn8; Wed,  2 Dec 2026 00:21:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B76316083D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796170895;
	b=bqBazI0YpOCyOPhWn6VC5ZJeWMLIZTjXw8r4r+yx06O0OQqSadnGcqCj25y+ixKILaLh
	 iNJfYkX93B3+NrGaapAGUPjWyDpzEW7F2npmb4UNjJ/D4/eTwqbuaw+qbJXExe+D0nQFT
	 UgI9pxhQKI7e+qV9QCup+5UazMndo+bjW5MNYaxXbAwLEpgr8kfSOwhnu7dmmRFyUzTtf
	 N8VwiNpam8PtEYKJgwyi2v7X4CwnfnyDIdjfnXUjtEzasbj0x16tusyYyTTnL0KwhyARz
	 nzY0EliWJsHO229mX7MpvahJXZqQr0NF11k/FrGwNNaPgsbwYCO6BA/fqhTe1sesMBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796170895;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=g392fzJfjJjMRCGusDtSC/rN7bC/ONb0alpVjJwms7I=;
	b=bKJrmc/D5pr5FnjTKD3+YOYcbx16Dj5YyRcKnbgwGYn0ZoPlkDZDebliyESx7JlxDMie
	 IjeKUuYCUl+Zl+TpWOezSUezXdPjBXCdUSGrDdPOECvwG8HLlMYIdLH8lxu0VK++XlcIN
	 nuOdNptBwi7w8Lh5mm+XpMME1VRCnA9lQrqbCb360xKBCBP1jJH2lUp9xiuSbZ4TprXcJ
	 mrM6VVpCs9zPtpmwoKZ2tRAY81B2gBa4AhA4IlKQXecmJjPdR8TKx630VtCaxHI/3cDvj
	 k4Qsai92RfhFMXXQXVDvPs6SW5J0dQqjnTSgpa18TsYud4m2fCFEu/iubeJQTkzjc/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796170895;
	bh=g392fzJfjJjMRCGusDtSC/rN7bC/ONb0alpVjJwms7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yPjZpl6fo1elrzGMP8cNMdxHIq4RYrFXQzNDxtWdxPUZTUs/GsCN+ErXY3zfDEpDF
	 KV8m4g7nDUs4AJi0CFTrRQCyYUBx0/flnkQqdPgkszGZA2YML3uP/shX5ZpB7lguva
	 kGcXiXBLPoPtMNHpfzO3YnechNoTNGs2qQmT3fa/L6vK3c3pLH9rAJkjMFWcTihl4/
	 6b3cZd7TKHEkcQ4LoDi4PzanbT5VY5XoPjS44c+v95zOpH7HGyhRZUV+URI3JLtwj4
	 16av7U9Vy8l/VX/cOlyhAjChHe0fHbgcb2KcwDBrHOu0vtKbwMvIH1lBJnlKBikwGs
	 jfxS6ueDfkI7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B76316083D;
	Wed,  2 Dec 2026 00:21:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DF527325
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:21:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C5130406B8
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:21:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5MvdlpkNJh6m for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 00:21:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0FBFA40508
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.10.208.40
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.40;
 helo=mout-b-210.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=lSC2ixnG
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0FBFA40508
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:21:31 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jfJMq6w7WzFpWh;
 Wed, 02 Dec 2026 01:21:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796170888;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=g392fzJfjJjMRCGusDtSC/rN7bC/ONb0alpVjJwms7I=;
 b=lSC2ixnGx8iEwsuO75MISVFQkpGOSD1hVxUMnZ/PhJeA0tm6vNcJYxcDi3tXufgZaCivq1
 gtNajly0H02xiiK2AWX/ZATvr2Ll9D7Khq+NRLNrLY/3fj6eMCMkLpw9acPSsHRK/l0GEw
 RC2oidcXV4XX9cyro2GfkgFGMjgWTZvs5k/hO5C9DJ7uTmRCADIk3f4az0Yt6Z/8pLNErz
 i0peDpVVAzFCC1x17IDSg+RIjli6MGyZ5keO7NFQ99610Mjr1pKh+iDGSvyyBlus6BQF5O
 17WSVfujdYi2c5EgtGgnZML9gXkbzGMAKP5ELVHPSfulxDJNnHYWc6bkuTBAtQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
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
Subject: Re: [PATCH net v6 3/7] igb: fix RTNL assertion when resuming from
 runtime suspend
Date: Wed,  2 Dec 2026 01:21:23 +0100
Message-ID: <20261202002124.3136076-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179616363685.3146.13049074289378045040@kernel.org>
References: <20261130213740.3323814-4-antonio@mandelbit.com>
 <179616363685.3146.13049074289378045040@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfJMq6w7WzFpWh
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does runtime resume still hit an RTNL assertion a few lines below this?

Yes, until patch 5. They are two bugs from different commits with
different stable ranges (ac8c58f5b535 and b75a1dea500f, 6.16+), so they
are fixed in separate patches; each one fixes the assertion its Fixes
tag introduced.
