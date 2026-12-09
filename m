Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D1B606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=luNWuf+h;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X8EdTRfA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6FF44055C;
	Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cLAtZUnB9BUQ; Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D6044055E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796815217;
	b=eeV+P/HT8739cXanKTW1XHm3nB/pzYNv03LBtqV7SM+BSylJOtkI6QmHrdmhFRvdM2Oa
	 /yzjt2PAve6VCTbOK8CYIIjRrFLghH/q+5GZ5oS84i+ALD6MUj+vrAqtQAKDrgDJLUafr
	 AggynDb7c6LwtXYRUOKlqGrT7skZFaLNpAlTsxnwmH3OQpIPS2staiKITVNHd23v6ylwE
	 LEzyJKTGZk9fuZgcc+51hUCE+J5PTW9oK8xcI7Pc0PgboQ0x5knDI59dp2vp0w62CkuOJ
	 h7zdL94Nh6HUbXLN6kdT1vzPeBixM34W/7VK37SX3W+ejEy4mP22pPUR65OSODmKvhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796815217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=YWZ2D6Jxr1dmfkOLtkr61gj+ZtQ37lJKcFkP4f15Jo7czxkoDd/07DWNdHX6WZsWgXAc
	 yVmiK+u8tmMNi9//v/EBjIpgzYykuT7e52LTn4WtkQq0pF6gSTW9pbCaMbyRQ1oYU8IZP
	 6/Q9tnUN5lflKhzXt7X0bi3Jp7aXV+HIZ4DZ2yw4lScnbx0nrsQHM2xHVWac41zCD5yRL
	 s1gcJ/Spd9h3PdLgigtbV9XPr8t2NcexPYJay91NOySvdbhKALLnJt9uKBItbNVK2CAsk
	 eu8894UBjwlQtxxsObTIpkzc1cxuV9ZaecLZkhxJLCZWpzUBZksTAywFo/2ENFaGdsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796815217;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=luNWuf+h+KpnWaUWuD1Imi5abysVtdYLwbpFJHQlInBCD7I6PiC+WrUiF/0UdvzOO
	 l5R/6p5yb1jaNLTANn70UGQwuwNxd6yfYcJcIPmrK93uOOZlAEfGj/zQcW6n09t2+Q
	 WbyzgW0lUcR18ijqReexOmhdXVeoUzR7Hfn6zCFTa+kV1hvlliUjCo1JmtTZLcJMjZ
	 DhpzG9vaEi9Myh65ERLTZblB77OInzmggL2HuyP6cI6/MnhZgkB+6DVEuqRJp6f+9f
	 00KiFNL8DLtyU+kBk23crOF2xbz0+KUAM93Q40pCj5xqBUcwM3IPPjmDwMMQsrAd49
	 wERyMI0xaI3Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D6044055E;
	Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F0672FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7CEC3400E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NU5ig05TXa6V for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AE19240076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=X8EdTRfA
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AE19240076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815213;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
 b=X8EdTRfApk4m8SmNOY8HaO45Kesr4FNtWHVV8xHflo8DHkPgFUD5QpHSiwQlfeue6oZhcK
 OfltwgB6UbryGJrHFljgyii/vcD2VXWPFLxuKwm29crwKhghe844fcPgnMsH9HlmfbDuu9
 w5bl6ziJn0n+Q3ZbA7Q+ow2oJzWgN4M=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-347-bxEIxYuXPvWyfY2dirHDVA-1; Wed,
 9 Dec 2026 11:20:08 +0000
X-MC-Unique: bxEIxYuXPvWyfY2dirHDVA-1
X-Mimecast-MFC-AGG-ID: bxEIxYuXPvWyfY2dirHDVA_1796815207
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 66A09193DE25; Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 17E01195605E; Wed,  9 Dec 2026 11:20:05 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before
 tearing down the main VSI
Date: Wed,  9 Dec 2026 12:19:56 +0100
Message-ID: <20261209111958.1145471-4-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256174@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-10-poros@redhat.com>
 <sashiko-outbox-256174@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: a7rdUNn3dD4yECVpYPSmycskMr5SnhTq6dBBSBYH39c_1796815207
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can calling ice_setup_mc_magic_wake() before ice_unload() allow
> ice_set_mac_address() to overwrite the firmware WoL flags?

Without the patch the function returns before it sends anything, for
every port. If the Manage MAC Write that bonding triggers on
unregistration drops MC_MAG_EN again, that port ends up where all ports
are today. It is not worse than before.

> While vsi->netdev is still registered, ice_setup_mc_magic_wake() also
> reads vsi->netdev->dev_addr without rtnl_lock() or netif_addr_lock_bh(),

ice_suspend() calls it with the netdev registered and without RTNL too.
The read of dev_addr and of wol_ena is the same there.

> Calling ice_setup_mc_magic_wake() after ice_unregister_netdev() completes
> and before ice_decfg_netdev() frees vsi->netdev would avoid both the
> NETDEV_UNREGISTER overwrite and the concurrent netdev and ethtool races.

Both are inside ice_unload(), which devlink reload uses as well, so that
means splitting it. I would rather not do that in a fix. The bonding
case can be handled on top.

