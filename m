Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC227606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Wb7EoQQ/;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Xc47J4A0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 80DF580FBC;
	Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-zzbBnI8z3U; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFBDC8108A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416538;
	b=bUGl9S8kKVszS4o/am5FWtAPaneev8ZTARrGmwChwzpuB7Xj7afZtX56ZAJGALA7Dpdn
	 /CMC1ldytvl7pPb+zepytaRAZ32kh4ddlRdCrt6bZ3vEBNSvf83JPVDaF3GaQlQrr/+5X
	 oVPLNp/FIeVLzSSUk2wSNvP8NWZgZtRJbGRhMG/sKC3xMeAoHAllwvZQW7bcQxv7N+aTc
	 8B6qczCpDB9+wkhed9Hm5OUcaCN/HmhBAKjlY15ZaZikTDn5WTIdNtWDUXf3ooEhd8oTQ
	 euAfq5hDazAeaKhLTqfnb8afTUH55qxvgmmiyO1vWfefbRHcvLuAW6Jib94JikGFl5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sBmXxKLlBxgtGjx8oXTK+8e//qAT0m26TSPwSZ/MMho=;
	b=N2IE7AnNE7t/Ibwp/T3HX0fDddeNFTszNErLvcgn12JNr9W9OllCc7gEawOynu4kxM46
	 SIcKfJ+DLI3Wzcc00+/peFbi8wCkHScJs0C5+JrOKk+BHv3XKH+zOZpbz++pxen5uVxeK
	 1k8iqK/oLbNQ8fhbqfoZF/p6bk4FK7jdCf7fE/0aykDycMM3K0rLcMAViJe5uNCfbsZ2d
	 7PrK/mW5T0f2crBWXHN86/tVqqwpXh9zlpXmjICZ0FQCflUFCYbJ2TCOclReYojryFaZJ
	 yUU5v+gVJnMOa71G0hrJW4Ak8XZOTt0hbnYOvk9efG+dgLTS4YguNGNLWJ6Ew3x8fWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416538;
	bh=sBmXxKLlBxgtGjx8oXTK+8e//qAT0m26TSPwSZ/MMho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wb7EoQQ/QYWtmMTh5zUzjFKd5IGVD+ZCd8h1VHM26JhHN93MOxBSMRcMEEfcSpF/v
	 crukbYMAN/5W5DrJkf+BslNVH31cVNmZfDRIgEFwWrv78OOso1WVt6HrOISBEPlasl
	 6e6kD4ZhgEd5M6vpTlJdJ/6m1nQ0jBk+CF1UeouB4GbeYmMrGAIXOI5KipwKnvSzaZ
	 hAxQBEg2faSCaPsiWoHC8viJV9zgFk9PHirk3N9gme2xKLCuWDLBncd1DW3k3vKUTo
	 phR7HH98D3SbyMljr1G9rXKANUh2zDkryHcu24c46PmpSKM9UejUPLJKQOQMRJdI6w
	 vELC+SEU/IGbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFBDC8108A;
	Wed, 16 Dec 2026 10:22:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EE6D2FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8075040F40
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fzo4aC8Y6VJ1 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B801140F12
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::105"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::105; helo=mout-b-105.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=Xc47J4A0
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org
 [IPv6:2001:67c:2050:102:465::105])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B801140F12
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:14 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jq92W5CCmz9v09;
 Wed, 16 Dec 2026 11:22:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416531;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sBmXxKLlBxgtGjx8oXTK+8e//qAT0m26TSPwSZ/MMho=;
 b=Xc47J4A0fVJjtBZPjywyLy3aFVfftec8e3nx/IG49rDwb6opLXE6Q0hxt87FFf5mIrez5q
 i+hiNW9qnAbB8NtzffGrApGS2GbixozqMxI2K4a6yJNmgZoUaHaEmi+vy6h08jml/mV8Z1
 MpT3MTqKRKVIIVyOt9QY/WGJdvZzQqI0ANOAwPbeyjll28wDi/cggfR1Q34NNL7RRelWT2
 z0JLRaeOqAxAlQJvLsXBFlwukq/U207rmv9tcvP3VKJtq7NEgtGYUJpVSKH7AlGL5XXT4v
 RL566+5QOgJM9zZJi6KVydWnRulw0d/+xK1Q/YD9IxezQ1MpHuu2r93VInyIfw==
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
Subject: Re: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime
 suspending
Date: Wed, 16 Dec 2026 11:21:51 +0100
Message-ID: <20261216102200.2576340-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726491466.3136.1758559415457845252@kernel.org>
References: <20261210153450.1913294-2-antonio@mandelbit.com>
 <179726491466.3136.1758559415457845252@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92W5CCmz9v09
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

> Can igb_rpm_retry_task() end up waking a device that has already been
> runtime suspended again?

Right: in v9 it waits for the failed suspend with pm_runtime_barrier()
and asks for an idle check with pm_request_idle(), which leaves a
suspended device alone.

> This isn't a bug introduced by this patch, but does igc have the same
> runtime suspend vs RTNL deadlock? Nothing in this series touches
> drivers/net/ethernet/intel/igc/.

Yes; igc's fixes will be sent separately, once tested on igc hardware.
