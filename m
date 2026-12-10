Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1F8606A697
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Q1FKxhZC;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PkxFqsTD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5216440BDB;
	Thu, 10 Dec 2026 15:34:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h6zhuPHKtTsT; Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BBC4440B45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916851;
	b=bd4BxFqAKzcneGNOsEsIV7KCIwkQoIfmIK5WZn0KBs709KEmeOngtxwpc7OMHHYRZFsY
	 W+/EJRPCmMveqrjaruWiY5j75mqEPpFc1QJHh34x3WFp0+yD8h1ahdfsc4yiy++iDjjxn
	 /LeviIAyfcwUtn6Pv9X0nTVTZJhLSJr7VCfFRtLew7tsVy82OBb11jPOS+SXGiNYYAMgv
	 e3G14OOx5UO1fchYrwb37NMeFs3TtpDQhQrs+2tlEFYBJq8LXwAyAjho7UcJMX8HBzS70
	 xcfS+njJgNxcgEsOW41zOPjpCw6nrTTLv8GlNsTbQVXC3msBxfPQKKXay40rXcggcNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TFTmR8HLdOFwtdY7PvhYhyFPjs/+GBtPE2+CLybOwFQ=;
	b=CdUttU9AEBiOj/bHuGWnFyX2Il/ttc59Spj02mPO7dpm84XQiCFRVH4U5ABsq3USV3CX
	 DKBnqTYbtbBFoS9YF5eNnKCMYuCBBPustiUqnJ8bDUdIt9q4Y0P1ILp+/CbXanPllTUtE
	 ptzn0o9Oiy9sqGdq3RuC+CK94MKSZF7ROE+RfqYSsJNaW9fU9zkgrXPmxh8IstOLiMLFu
	 q+T9+kUxYwOE/5/Ex/PmbbAkWewNYKnOpKqy9rBgsNt4OPSGxzYrxpGLzMEfvyliuCT+E
	 ue2vqWEAWjI4bNspK1logKLIXCj72Wnz3zzQ0Q5A+AdXnEe6JwjT6nqLoIQcRGQU7iw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916851;
	bh=TFTmR8HLdOFwtdY7PvhYhyFPjs/+GBtPE2+CLybOwFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q1FKxhZCK4CdJwtP6DJ1nGwOvtk/Se+Xo17I/6/yN7+uGMMQxqoxFOcIW+BdcNQsc
	 xO/0B0eM4edx/CGH8laJdyac8p4Ea80MAWeXZLfqZUoMUXfWz/TFrs+AuLM4TqByWb
	 YfdkMBFQ/fOyj6FgZwsXAbVwuu003jMD0cpV/aTH/HboaHVP1VppQzrRZFMmqO7mfJ
	 jxQ8F3GPWBAPtY+nM+orEJixNTw6Et+d9MNgDWbOzqnAziZX3vsRrkXcQoLSvlDYoI
	 nWyATF4YVAhpAGxnwaZF0DTEaSoh/yPkiof6vRTsYAjho8VcSsMh3noYVxbnM3wJ+U
	 E+FfuRf88h2hQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBC4440B45;
	Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D630478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3388400E4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W0tmX39CSiJ5 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1EBFC400C4
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=195.10.208.61
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.61;
 helo=mout-b-201.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=PkxFqsTD
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1EBFC400C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:08 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jlcF909nvzLlTh;
 Thu, 10 Dec 2026 16:34:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916845;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TFTmR8HLdOFwtdY7PvhYhyFPjs/+GBtPE2+CLybOwFQ=;
 b=PkxFqsTDeqAzU268X8D70bmyKdeMV9Wass9CYEKNLrD+WwDN7kzCQqloJJpB4tH7kDdhG/
 p43Na2XuS5KGEqdZ13/2pfoc6IT/AA3PXG2kqBJ+K9P5ox3vDPbBKVChPQAjWXG91N63mz
 TIat6o9zTh2iT679W6ir2LTz285lbsWEzKV5qbd/lmAZYayE6irPskkeUU/0i0ZwbeQMxZ
 R5OejVhCx4N28GfcrtFxGis4hKqCYTI2RD8Z7ER4Ga9nzhFJckPqCKQTcDGZflmSB+zUNF
 5Yk5/M91TPykVJQsGUX3GGc+MJjSP4ZOAlw4eatLMZcJtcYl6ZjT4jScBs2weQ==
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
Subject: Re: [PATCH net v7 3/7] igb: fix RTNL assertion when resuming from
 runtime suspend
Date: Thu, 10 Dec 2026 16:33:51 +0100
Message-ID: <20261210153355.1911412-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625985176.3146.14979962176226526203@kernel.org>
References: <20261202002317.3140591-4-antonio@mandelbit.com>
 <179625985176.3146.14979962176226526203@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcF909nvzLlTh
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

> This isn't a bug introduced by this patch, but the commit message relies
> on the MSI-X to MSI fallback in igb_request_irq(). Is that fallback safe
> for the hardware queues that igb_configure() has already enabled?

Pre-existing and not related to runtime PM; it will be fixed
separately.

> Does this fully cover the RTNL assertion on runtime resume? A few lines

Merged with "igb: link queues to NAPIs under RTNL after runtime resume"
in v8.

> This isn't a bug introduced by this patch, but this check uses >=, while
> igb_save_cbs_params() and igb_save_txtime_params() use >:

Right, pre-existing and not related to runtime PM; I'll send a separate
fix for igb_save_cbs_params() and igb_save_txtime_params().
