Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75061606A33A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 15:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Fo1QKkxs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8UMRsqn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 548CD40C18;
	Fri, 18 Dec 2026 15:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g4ZKI1_N2IiE; Fri, 18 Dec 2026 15:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D244C40C8C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608106;
	b=HsD3aXC1biHb45VeXgE4nXYoQxhgX3Jz6DbnNzjQQLa4d9cdbZaZ2JSfAa5GvnP+xbM0
	 9NJsMFuAzIa5zHAW65fQ77IDAn4kawVL17DfH5sQgzYWs4olBOitD0eEiywbqyfCPhWmc
	 +bENw85tPYo2zfqNvZ84V6GxSNEfADUr89jPhTJHnZxpHxUubh+Nrw2c0TB1EyxRzhS8Y
	 Y8FC9LXYMduEGwlr6F9hT2BASrBdC0XbfIB8KOc3Lght43MpZfM9rQaIAUiRQdi2EGdeR
	 Chwe2j1f5bW29NDjG+w95WzEK1CyPqaWs4J6pWUKfTGXpzdDjW/m1ZbGUk+aCianMbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+tDQubddLl+I5iGtYUYoNIg5lMM+z/38LM00vTxcZiQ=;
	b=ZN+VEPM1P+REMj86CQioabp2s3LWPO429HNB8hbomx9r3gLO76T9eqqRs/AcvoaNSUf4
	 G3pfTQ+O/zRSuos6FAZk0x7YjO+O/YHPjCvqC4UWn1AMD2iLJCEsNlLAp33DoSsXzrZ0y
	 D+lsMxSvvws0tkeMf1RqpwKOL3CgR35K6MGvz5oCkKHT+fHWoOyGCJRJQagTPBcMFTX43
	 KJqp4SkgCPt8hd0c8vMdHnAspuoI4lYRfJU2aRH+5txZ+hPbPH3NHzD4KhbGuKZnC06WP
	 bAgtfMMueFrIK6EFmhlBTh6CTEGOFvMY9NvVToReWlwqbRA8X7wTcOVOO0s0FAdsVIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797608106;
	bh=+tDQubddLl+I5iGtYUYoNIg5lMM+z/38LM00vTxcZiQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fo1QKkxs9TcDrMhPgu4zGH3aBl4uL4omevTD1ZyjvEJL+wYOS64nFZQ/1HoYw+pwx
	 JpbXaYJzC7QQ8/+GZUpknrt//RTJusall9i88G+I3OezHS3Z5jrZD8KBKiI/ZjySXn
	 mJnPVnxH8HqgPUL0BYDw1ZqSAHolx+GhtZ5iw9TIjQ8PtVMu6ohIjWqaVtI1Ns5zjS
	 YadPdAPeu01xcyrfOoGP5w/BCaDbzPTwUYzfqBrE7WoKBbUiYOl/+YzeGLkK662XaT
	 VcEHkFYAcMOKusZV/ZVID+WvnMru92vvZgsQmB8C4z9XLQH1bf44pLZz5CsbqNhcHU
	 7auNonGtu91YA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D244C40C8C;
	Fri, 18 Dec 2026 15:35:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 66C1EF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:35:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5839860833
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TvzPDPboUDLy for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 15:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C25A60697
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=m8UMRsqn
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9C25A60697
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:35:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CC56F605E7;
 Fri, 18 Dec 2026 15:35:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57701F000DB;
 Fri, 18 Dec 2026 15:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608101;
 bh=+tDQubddLl+I5iGtYUYoNIg5lMM+z/38LM00vTxcZiQ=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=m8UMRsqnujdP+I5PCxalpyQXrFdQWTDpKcHX5ayLKggKJmh2+EhMmR24qEr9ZJmGN
 78CUO7x0Szktlz6LjemNLVLdw1sjidLRSjd32xHCli4XsUsvedbA7fafuQ9BCTQgJf
 k0r2cPmn1VhZ2JABbpnhcWIei1jDcYcTSB3W6Xee5pEIODxk5+cYrOg7VDaMS8bRb6
 CJglJtVmpMSUq3aQ2JB+X6hezeyJVV9ru5+7+47V3WAx2J3YwfDBA1wXYiK6LIfO/x
 G+jedkp+bihdDt5Wmx605pgZKA+XF6N5ts7JwMQ3E/MmW0X2Kg1E8jucXPlCpt1FgW
 poP2YXyFzzDAg==
Date: Fri, 18 Dec 2026 07:35:00 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Petr Oros <poros@redhat.com>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>, Michal
 Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, Wojciech
 Drewek <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, Patryk
 Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>, Aaron Ma
 <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc
 and switchdev
Message-ID: <20261218073500.53b6d943@kernel.org>
In-Reply-To: <20261218083524.94320-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
 <3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
 <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
 <20261218083524.94320-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 09:35:21 +0100 Petr Oros wrote:
> Jacob and Tony acked this series on Dec 11 and it has been Under Review
> in patchwork since Dec 13. All four patches also have Reviewed-by from
> Ivan and Jacob, and the Sashiko findings are all answered in the thread.
> It still applies to net as of today. Is anything else blocking it?

Please don't ping us if it's in patchwork.
Backlog is 1351 patches right now.
