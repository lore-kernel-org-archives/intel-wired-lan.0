Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56485606A325
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=d1mIaz5S;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MtZ0HeaH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 302CB81E9A;
	Thu, 10 Dec 2026 12:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uphE-J9b7UCH; Thu, 10 Dec 2026 12:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DBBCA81FE4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796906932;
	b=lS9pE44hp56WSUXz0+60gJLIUKKPNw2FkID8QUlnZcLxptKL+Aw4yNyUuf+XFmxZCFRF
	 QqPN8mgD9uCW790uhHyvIE8LfxWGtMVp3UWBG5gCuCTGGu360oOqqB144b29+Xk5Mlcra
	 VDzFYL7cvwHTXMM6yKIDbRyg0a9lnW+XOqS+2hX9kLV2pPPaKstteMA+u4akwOcE0o//h
	 V217N6uy9j0o1w5OEGgHy8nHPaIyNUxxge++AZLi7iM0jL4aWYr6bOcO/MfoCK7hxzjhG
	 hfg42WK2HVLNvxfaLY1tmzns+U2ynQWgDkqJ9plrDcDqkou3Co2eVffdRZST0RdVEPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906932;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tFQ2xMQcrlsc87IZZ/QT10+WzflqiRFCRib4GIcJKso=;
	b=m8J5c8008XBXDxBC/AnNNT/mojY3JtkgRGRFqU6HA76zV8oFy4FLPVVP/GzJv7+PemeX
	 M1KUjTxYHN2sSZttqZt/f9fNgm9dvO7NJkdxbVwNPBWooy4nCdc4PTAB6OQ331RlwaffF
	 yMqWtAL9uJhaLmhYFSRKASqwiGtaWJU437duq+xJzRUZuWsplJWzsLGLXlGI4yZzzwl0Q
	 kJu5WCubZN4w0+Pprx5J7M+V53DIAzcUx7hAJBXdlhJGLYYDDa2clIgiKcmT3Kl8cnGzO
	 jcF82tqlAza9++bxnno/uq17rbraxS2x3rLrsp5LhGJb8bzv3Y/Rj8G7/jt+NjtSsdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796906931;
	bh=tFQ2xMQcrlsc87IZZ/QT10+WzflqiRFCRib4GIcJKso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d1mIaz5Sxaxl8x9wzqYk9yQpQ7yc/2xoUWm5PNYBifOqRahsid/RSJUvnW8F2trVF
	 x9y7FfkLs0EeOdqguQKP2RVyxg9fdptAJlA0V+UICOGLahsukYA3MC62B5wb7SN9kI
	 hsHIIyKBsUBjDe0sOn/d8KgqS819rZ3DvyLlQfcsFOicU+y4IrVekF/Eq95RhDQrnw
	 q6UVvvF/k4sBXvcIV7/f7h3xIOseqJ8FYDU/ENubCRlfy+pUtlX6xIRKdVNtvsK1+M
	 a87eyxh2Ma/QS7+pGl9m94tZLmHybVAliS/0WzCP3yRkoc+rtNxTlWefw4euzAyrRp
	 6QdqDMm3zC3+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DBBCA81FE4;
	Thu, 10 Dec 2026 12:48:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 09880478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:48:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DFF5D60A6F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:48:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Byg4HmInewc1 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 12:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CB1060668
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=101.71.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=101.71.155.101;
 helo=mail-m155101.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mail.sdu.edu.cn
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn
 header.a=rsa-sha256 header.s=default header.b=MtZ0HeaH
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4CB1060668
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:48:44 +0000 (UTC)
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7076b4139;
 Thu, 10 Dec 2026 20:48:40 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] igb: Fix potential I2C adapter leak on probe failure
Date: Thu, 10 Dec 2026 20:48:39 +0800
Message-ID: <20261210124839.180177-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179483892696.3291.3267390747514422182@kernel.org>
References: <20261116-c29ba55625-net-igb@mail.sdu.edu.cn>
 <179483892696.3291.3267390747514422182@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fffa86603a1kunm6b784e2693689
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE1JVh5MGR5NSUNKHh4ZSlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
 VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
 b=MtZ0HeaH+uLCWT1rQzH9/CLYyauyskcOqU2G6f0DPJmPl1O0TSFYwo3aPwaAzxhai23oItV4D1KB/4+BYBpWGRvMZpsjpmMkON9YyahxDVXCLMWAwjebEVpN1BxebB9zaPI9qWzAd582tpeYBVQJVJFCWENZZpZgnN14uo1h/Do=;
 s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1; 
 bh=tFQ2xMQcrlsc87IZZ/QT10+WzflqiRFCRib4GIcJKso=;
 h=date:mime-version:subject:message-id:from;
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

Hi,

Sorry, I don't have access to an igb adapter, so I haven't tested this
patch on hardware.

Thanks,
Guangshuo
