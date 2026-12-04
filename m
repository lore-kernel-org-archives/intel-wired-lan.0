Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0062606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 09:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WoyWqEOO;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UWYDkFGT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98EB2857ED;
	Fri,  4 Dec 2026 09:30:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M8n8WbeVl5Ks; Fri,  4 Dec 2026 09:30:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 14E7F851FD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796376607;
	b=Vs2SeCesZSJ7bXgA4qZTW377DTh6x6xuAmhNymYZGOekmda4jWL6zDDQVZdKEiT+qU9G
	 7lX8Uu53cGnTPX48jCECm9I33LnhvnWEVdvvXyYK14sduneMBH0vbPNCnjYjxCDlqJxdv
	 ZL7YhEio0msu/kZ9M9Npsn0P+MY+ZtHOVw/cCsDHntzj1JLkMIr9IZwLLzeuCj7NuPayG
	 UZMYAH0uueymm4dOb+SrOtB1zPfdWwJaf1Ba5EbRbTPfQ8Bw2ZzHD5DY5kgtEiSKxDZYp
	 TZuRCbpZd71Aj+oZerR1zZoNcbp0Prp+8RkmiS0nSAw7jfgHICBYbqii59HyG8Yf+PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796376607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rAcd33x2KDykcImPHGw6rR9FIsYwxC79DhTIPaZzqEU=;
	b=M0sb9nRamIlwXE54Z6F9Ft223dKKu5bWu/EJYmwx1yWhU4RnlnsIupUt74YDV5I9mQbC
	 qfTLcO3x7E4ZklSb+T+GJPqjKgmsdwDhlMpStn72xKLXqVbCQG2nK2Un/YzrUzoXGnymY
	 0Mkr46PD5gvzPUmLDupE3kM/Bk7t1bM9zlfcyhzp7zHkxskzaSV2PPIBb8tsO1HngKpKm
	 WgCd+xluoL2Hgh4jNr++Y3pDdwIjjXZDzFbft5SjphGGt/U9MsN5LUs58nLjVypSHDcie
	 zXGJCV8bhQzma0G8bphI3I7ET9RqDYlv9GTBBfv9yf0TLUI+4zYUZBGuZNQyNHSA2uA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796376607;
	bh=rAcd33x2KDykcImPHGw6rR9FIsYwxC79DhTIPaZzqEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WoyWqEOOH+63M0xSQNgzwFdcbbNwZS7q+lVMlOyrcmkddn6YzW6SDRmbPsh8La3E4
	 YwZsGLcL5xpXVJ0gmOUFJ/ahbzrC+1tbVi5rzN+bZuUQl5+hvE0ZsJpdg0cLl7tsrg
	 y7KDXxlmlthuDjb5WANtQUwpQkqMOiEMTZV1nUmSksf1t2CUiDJO8DS0uIzGEnCyA3
	 uJ48mF2cANQPxMyQnCTTusjEbN6XSBzuLKmq0Zwh6lG5c30jUJV2Xxd/nsRQlEoqBe
	 xqBW7Ydi4LISUBXfCPVXlZs9rWhIcI6MDPimcnH741pNBvgFtf6It5W4t02F1mxAHV
	 C4iaTDFiD6+ZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 14E7F851FD;
	Fri,  4 Dec 2026 09:30:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E16562FF
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 09:30:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DF2DC40D4E
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 09:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c6izrnW3dg_r for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 09:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9335240ADA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=UWYDkFGT
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9335240ADA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 09:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796376605;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rAcd33x2KDykcImPHGw6rR9FIsYwxC79DhTIPaZzqEU=;
 b=UWYDkFGTc4OsvBePVORb9+TW6S7K89AkIAulOLQk0YHwsuNZVH4uOoPGdikJTjntJpKalh
 9doMWQeQaeYe1aQbjnglaxzcPkjNKF6KD9XqtXnvo3P8xnQL2Qu/v6HuheKzB0js7erKr6
 J/oJ22PYtMOKVHqtmCpHu4wIVvsQ/Q8=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-591-U7QDla5fMf2RVHq26L4Xjg-1; Fri,
 4 Dec 2026 09:29:55 +0000
X-MC-Unique: U7QDla5fMf2RVHq26L4Xjg-1
X-Mimecast-MFC-AGG-ID: U7QDla5fMf2RVHq26L4Xjg_1796376593
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6EEB218FDFED; Fri,  4 Dec 2026 09:29:53 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id ED4E13003E8D; Fri,  4 Dec 2026 09:29:47 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Alexander Nowlin <alexander.nowlin@intel.com>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] ice: fix DPLL registration on boards without
 the SMA clock mux
Date: Fri,  4 Dec 2026 10:29:41 +0100
Message-ID: <20261204092943.3830090-1-poros@redhat.com>
In-Reply-To: <179633228142.3146.7257777743538378508@kernel.org>
References: <20261202211046.3007751-2-poros@redhat.com>
 <179633228142.3146.7257777743538378508@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: LTOOFfQ--GY3wwpE4lrc1hAn6YT6SPO67rBSxW8YBho_1796376593
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does ICE_F_SMA_CTRL guarantee that ice_read_sma_ctrl() will find the
> PCA9575 expander here?

No, and the patch does not need it to. It removes a dependency instead of
adding one.

Before the patch ice_dpll_init_info_sw_pins() called ice_read_sma_ctrl()
unconditionally, so every board where ice_get_pca9575_handle() fails lost
the whole DPLL registration. That is the bug being fixed. After the patch
the read happens only when the netlist advertises a clock mux, so the set
of boards that can still reach -ENXIO is a strict subset of the ones that
hit it today. Nothing regresses.

What remains needs firmware that reports a GEN_CLK_MUX node while no
PCA9575 answers at the GPIO_CTRL index the lookup uses, or a BACKPLANE/XXV
device reporting a clock mux at all. On the E810 timing boards the PCA9575
is what drives that mux and both netlist nodes come together. Such a board
is equally broken today, so it deserves its own fix with a reporter and
hardware to test on rather than a speculative change in a stable backport.

> Should both helpers also check !hidden, as the register and unregister
> helpers already do?

They could, but it changes nothing. The hidden pins are never registered,
dpll_pin_event_send() returns -ENODEV and no netlink message is generated.
ice_dpll_pin_ntf() already notifies the hidden CGU inputs behind the SMA
wrappers, so tightening both helpers is a net-next cleanup rather than
part of this fix.

Regards,
Petr

