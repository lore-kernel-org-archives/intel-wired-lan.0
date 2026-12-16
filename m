Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54117606A326
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Fr9hgA+o;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WLWtkDuS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2EBBC81EBC;
	Wed, 16 Dec 2026 10:22:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R5zT-LcE15DO; Wed, 16 Dec 2026 10:22:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 521B7811E9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416542;
	b=dkS/nBE4jgV98mW7N7bBR3b7mRLLouIRrbrU56tS0HIEv68DQxRU1dBERA6WVQsJ1WZt
	 tvP3Aw6i7VtsaLMnUFOhAFBBPnjjyotESKQUeSbYZsdGDrFkncKoDCJ17sHhxtIejPjLW
	 S/jyj3ICO5LS71HLcsnqAWvLv7ZJKPF3nLzJP1d+WGYYkFvARiX0xyq/bzQmxeuDerHya
	 SI413DWrjS/5eJDKqD3aqxov0x6f5wccDZog3y7fQdYSD7jwOpPqgUV0yJ/Giw9KqisPH
	 FFmSrcsenfAE2mDmbg+FSILEcRXaVsnYzRMf6HIhLZ81raYNvnrdYlfemGWLWdgFyMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=OKSiNpnA0isEdkpbQEuCivsWD/t3HESW+XRrkQ1rh68=;
	b=OZboczLrfEIWooiBuW5UGFoFKX/uTbSF7vipVOJN52s3ET1qxmA98bP/a2Ycq4ezM0bR
	 T7r3yls364+EyZpJ0/MjVRnHxTZYZcUSWb68iVJaHtfH2IwAeI/gjmnnBR2NVNY/QsUYC
	 x3xPAUY0DLq7CZ2SyirMSBaHUEGVf2ENC8Dqn5+aDQWn/kijs6l53zu1+/NXs7XR8Wnex
	 kliioUdRaWPp4Hp42nJdN2Lw16qAnJAbckV0CkPPP3XEgq9521XlV32ymvm6zdEB4H1zR
	 1+HJ8DxogPrIQfSXhQhnrfmUFPoyKOnPR6jMA+F5Pr7oFeneyRFl000Zt/fcfJWP6dQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416542;
	bh=OKSiNpnA0isEdkpbQEuCivsWD/t3HESW+XRrkQ1rh68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fr9hgA+o/zRCeU0E+/1Ust8QXfyinaMSbO2GRBxdtNiWHCFPLjphb2pvWrZ4doJnN
	 vKizKkRPIpyX1HV/iipr6pUacxrbmiR6vg3hqTwkmvkqODiJf/dow8smdq4+kBzq44
	 oBLULQ3ObgsoLs7SulAYGYnRBIV1EKnS/TxMZrG+eWmRJUbkNAWCYa1YMtELqzYcWr
	 hHyS5ZSBnUfFaALzBPdsMhkG+1Vruq5q/OMOf4VjVYlnip29EF8qDs1fGbglwPLXxy
	 H3O5l/BGH8TboPpzdhY29Lxz0bI+sZ4pCThDhz/6++H/qmFBmz6bC768bCG5mhw/9G
	 IH5rc5iJRJylw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 521B7811E9;
	Wed, 16 Dec 2026 10:22:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 21F3C111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 086EF60DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id byMAWeAva6xm for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D183F60E3E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::110"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::110; helo=mout-b-110.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=WLWtkDuS
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org
 [IPv6:2001:67c:2050:102:465::110])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D183F60E3E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jq92b2rhGzNlfr;
 Wed, 16 Dec 2026 11:22:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416535;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OKSiNpnA0isEdkpbQEuCivsWD/t3HESW+XRrkQ1rh68=;
 b=WLWtkDuSRoJHLKRtKwAhDlwLiTgLjgzCDQTRSzhrUQZQ3smKB0o/aMcMdbCNufi/5Qwd1K
 a0/wSU0yFD/5Y1aOA/GwwDhTR7U5reYigcWJOm4mSrW8uOE5Tvu1VXYwQKrO6W6KiK46Xk
 XqYI4l+duZDqepVNzxwXANqQFQa/wxVbRx3N4ZW4jBYHTknVJd1fisDVUTxeyo5aU8UHUz
 cTrADGVm4suI/fMU1/xyEvewMZZl5E40vHJPae2K2EohSKEKlwcyeMKqQyH1mNqoJAk92q
 +Ws4dVHy+0axhJPNE4KVyis8EacSPbwc5qtnGbfDhhZ5PLdySpTLQ8ygB8znlg==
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
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
Date: Wed, 16 Dec 2026 11:21:53 +0100
Message-ID: <20261216102200.2576340-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726491677.3136.10547350945920181271@kernel.org>
References: <20261210153450.1913294-3-antonio@mandelbit.com>
 <179726491677.3136.10547350945920181271@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92b2rhGzNlfr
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

> While the device is runtime suspended, num_rx_queues is 0. This path then
> skips the ring teardown and goes straight to xsk_pool_dma_unmap(). Can a
> concurrent runtime resume pick up the pool while it is being unmapped?

In v9 the resume patch comes before this one, which now only handles the
missing Tx ring with VFs. A backport of it then doesn't add that window.

> Can this load of rx_ring race with a runtime resume?

Same answer: closed by the resume patch, which comes first in v9.

> This isn't a bug introduced by this patch, but does this gate cover a
> runtime resume that fails?

Handled by the resume patch, which comes first in v9.
