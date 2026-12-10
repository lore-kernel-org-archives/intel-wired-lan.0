Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA95606A687
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zOcxlzx4;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BoSW27TL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2344540B45;
	Thu, 10 Dec 2026 15:34:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FEb13t6jSgc5; Thu, 10 Dec 2026 15:34:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8999940BC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916855;
	b=LvuHtsRtF9lLgCNgtLbsZu1hAzfhcHo5859Mz1c7tkIA9Ix3pNsfyxFS25loGBhnwX+p
	 4PBaBWRWoS/MsalC0iqmBTqJvR2jyjk1qt4G2jwZvt/SsLHwT8bGOCH/HvDhaRiIoFGVQ
	 uvT40Xibj4Mt1YMGsma/N7+ebdAkjbO54kgUecBd1pDC0CbRbSh/oXEjnUgSp44i3oZNT
	 02Q+VIOctqFzMZTinEWI1d37zX5aoZOOiB2zPtkWMiBW/dSNR4+YeBDXAuLlgenqt9qwX
	 YY86MI17YQYxINqdup7v9CRh42Tqcu8ShQfq5HIh7814tSDgsdFCUuxENgn6MZejqeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=KDH9hI4RjL7DqpwTO7qNPtdQp9jX3VUkOV+kIqmgocU=;
	b=JERnCD1/hNgXsF/DZsuA+M8t9LTjFDqPFRg7J/FjMry1v6mCiyKG6O04z0tUN12zYckW
	 1AmfEIjCKrOpvux7MSShSJX4LwzMeXeGWR+kdz92gB9RW3+WJIRyNcNfQVwXaorrjnulZ
	 zOn6IaND5twzvFkVPmOrrE5EAaZA2Hr2tAGTzKrxlisPjlK5s56SEB6wVG5tOJPdpHhMd
	 logUL/QBJPS97cG13xym+xFkCB2TJkveI62V6Cum4nxuYDmCRgYgy1DaJvOF1mVBGKokI
	 0L9Bxskvb0DievuaGvNS2NJDKBlgPHHFCMgB9sAs3WYwSv09tfYFNoATna4tjiqUp/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916855;
	bh=KDH9hI4RjL7DqpwTO7qNPtdQp9jX3VUkOV+kIqmgocU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zOcxlzx4xIz98gI1/KEaqZlaJgVFaVu5939W+f/4XCndsYx6slSn7G8rZsfSxWOxx
	 nJMiGmvKzd3rlxT09rFeqiYvUTp4U2GzeMiwZceazY14PMCkQrKZAWIFaz4/0w0k2n
	 5Jjj7feY2zDSa58xSgTDWs848J8yefBdqaJnankm/yPVsIssd1PI3KVMknd9OvkzFI
	 ZSxJ5BcDeoRUjyetMr9SoH1haa9oc4HOpHMAsovt9US+ABQbGC2mf04c333pyCboxt
	 OT0GSVeh9dWXQHi8ZbZYT+oXWJjvskwF7WuKoAo1jCjJUMhtPEyh7h39QuRhJ/7IuK
	 rs41yVmIadxwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8999940BC2;
	Thu, 10 Dec 2026 15:34:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EA0ED36A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D063060AB9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k7JqsjK6xtAx for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05C3960AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.62
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.62;
 helo=mout-b-202.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=BoSW27TL
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05C3960AB0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:12 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jlcFD73bCzKmcs;
 Thu, 10 Dec 2026 16:34:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916849;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KDH9hI4RjL7DqpwTO7qNPtdQp9jX3VUkOV+kIqmgocU=;
 b=BoSW27TLtMXhS4/6QhfwshKGYMFapUBUp89MUeI7GMLvmmOiPFJgIV+gY86QJc1K1zNZxJ
 V/6q3bggU1+IxmADyJhcj3PlcuKlyV0Jn/psW/lqCEeKaTwZPkulb0kCUZF0fM1M25LDmy
 RpxfKIV7FMjoWkhmj5pGnCuk0sTRSURmaCEj3dqd0kc7l+kyC1fBhp7b2LWPGRCqVLHyso
 dy1wV2iAhhCt644ytNWtcyZammInm4P4OroylO6WNCoCLYkj9ReluPxQDF328OSY23d3xZ
 Di5OFmqjPlPdM9TkUPK4jzC1BIONICdIaYDXcUhrshgyxd/yjOoFO2NUq6FrfQ==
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
Subject: Re: [PATCH net v7 6/7] igb: resume the device before changing XDP or
 XSK settings
Date: Thu, 10 Dec 2026 16:33:54 +0100
Message-ID: <20261210153355.1911412-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625985576.3146.4302216571406577976@kernel.org>
References: <20261202002317.3140591-7-antonio@mandelbit.com>
 <179625985576.3146.4302216571406577976@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcFD73bCzKmcs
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

> Can this netif_device_present() check race with PCI error recovery? The
> PCI error handlers change the present bit outside RTNL:

v8 leaves PCI error recovery as it was: igb_xdp_setup() only updates the
software state when the rings have no resources, i.e. after a failed
resume. PCI error recovery keeps them, and isn't changed by this patch
anymore.

> Can this software-only path leave the Rx rings with the wrong
> rx_buffer_info layout?

Right, that's the same case: fixed in v8 by not taking that path during
PCI error recovery.

> igb_xdp() now calls pm_runtime_get_sync() first. With that, can this
> check refuse a valid attach on a down interface?

Reproduced. In v8, rings without resources are checked against the
largest buffer they can get once configured, so the attach works, and an
MTU too large for any buffer is still refused.

> Is "find the device down" accurate here?

Fixed in v8.

> Does the rx_ring->desc check cover PCI error recovery?

No, PCI error recovery is pre-existing and out of scope here; it will be
fixed separately with the other XSK queue issues.

pw-bot: cr
