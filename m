Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB2D606A336
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ICvTvfEN;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pOQU6fuC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D602811DB;
	Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gKL_MNScZLtp; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A354B811F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416539;
	b=WZvg3U7wdpvLMjPS04SKk0/dFtQf43nDXu2eHfxK6fDu2MnnRq2Ce1LT6wc50/TFMye/
	 cacmBW0qJxgUTDAjuKF7KKv2v7Lb/4ZY6/RLaCw6pWDUFBti4jBKEMZFldDgAqZO9yx8C
	 T0Br1LRHyTwdRQK6GHk6eMrKnkkQMRgw933tE+ppe/jqedBF4+NnTsVDSW4z/kw83rpgb
	 TLJ10xOuxSBpNajcnotXGrVczoYGlCApC3uRKFK+a0H5YnEPdu3tbbaVIpWXvVn1x3bsa
	 Je2rGNK64HU3vzz+6Bh6QZss2408Z4JdEv99sIXibE7y0C6MQxlHiWQx8ETIF1f/XvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
	b=EQE0yKgSp1UosyL0DGh3kZqRPtm0cTsjVTXQEStdPWjXaQsh1tIPIvOir4/XrNmv06sP
	 iY8br+Uqyvqma0A/VXS/S5eMAZAWwiYGebdyNQVBZQ2TCRTJoL4Cw+wETY7aPYMwvQJuR
	 ifemlxjCgKM8v/XlEn0+Dywe841Lqh+sjed6hOeAjZtaFf0WKepgrgX1pixsoc2J2fCZo
	 4OSZTvRAM7lfAh519UE+U/VYLCrbpYOiw8T5O+FjIvg+v7GrAtcCc9xSJXpjZRFEXcqGC
	 skRYxGtxIDiM9rYt6Z4OqkzpH42Awrgizz3ok9z4wQUh4IfhycjC6tAmz3xk97xaxyA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416539;
	bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ICvTvfENhWHWoEbQuQVA+05jBG9ZpiBatNWGcNVw4hA5y+5d51bMpVyQlRZOPB1YH
	 e5GILWsVulXIx/echxXgzcH6xERftE1klDoHkJdykCYTUUlZL2EZTPPxxB3U5AnI78
	 noOeJHESyIk+CbxM6uARLszw7wRKqTEEkJZq+U9doo6daHdxvWphE3xTO+zzTHhPG5
	 og++3LEefFCsejteqUjk13I08tavPsKN7u/xogwp2k83qnaC8G2wMsphtO61uZQspY
	 p3pLdFs89veN/geTj4hNdhZj+H229MLP0BCZqxIrdmRktCeqVIMo9r6miuO19n/c4A
	 HJExgiwLB1P+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A354B811F5;
	Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D196A2FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C332B40F06
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 344Ag-qkPino for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0DB840F25
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::201; helo=mout-b-201.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=pOQU6fuC
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org
 [IPv6:2001:67c:2050:102:465::201])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E0DB840F25
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:15 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jq92X3h80zLls1;
 Wed, 16 Dec 2026 11:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416532;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
 b=pOQU6fuCRrpIZnD5LnYLuXbtjAU8vCDjT9Elnc78GnQ+Pprixb2frsRaspBGunQkXf1Jqa
 C4YFMuXP5/VppLG5bpgLLJrQpSqbjFXWU0udSVb9fxQSYMDtYYLa0OaQWox6CQXTx9Thi+
 FCUpf0IiSjnTtEz7M5Y4JXpQQ14Gc2hk5tLtgHutAx06ZWTtFmYFPTBwGTaHbasCtPIQdK
 xVBsw62UIlzC1dzXKEaSXnHNNgDTHthyJRg0ZgfY4Mo0kc3KWKzFFuWsLU9gp5TpLzGVvZ
 Dps4X7HcZiK70iQ69UcVKk/UIceJbyD5c1Gp6Nv6KwdfmeW6DTMwoi/qOt4yOA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
Date: Wed, 16 Dec 2026 11:21:52 +0100
Message-ID: <20261216102200.2576340-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263833@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-3-antonio@mandelbit.com>
 <sashiko-outbox-263833@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92X3h80zLls1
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

> Can igb_xsk_pool_disable() race with igb_runtime_resume() and dereference a
> NULL rx_ring or unmap an active XSK pool?

In v9 the resume patch comes before this one, which now only handles the
missing Tx ring with VFs. With rpm_lock, igb_xdp() is also serialized with a
resume that is retried after a failed one.
