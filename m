Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172C3606A696
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cryRus7Q;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjzjUK19
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7E0B4051A;
	Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xvpEyCqsrGVH; Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 64C144051C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796815213;
	b=hKMzroVnUzooV1XYwypXNEYL0asOKUIHAfjlJZDZ3X+6FB2qEpCAU6IigD4DG0pyhb2l
	 Nd18Bj1EJE9w8B1P32A/QBa3VcexM7AjJwxqJB+HGmQpRMZM0rSC2OMqzjRcztt/9/sQm
	 81vl6EC1YeTLBr2dUOsRgmNVDnEvP5ggw1ndXxjIImF3Cp7km0/OdNS+ozZxdYUSZ0gs3
	 Vofktt7c66pYmXr7tu07PNod3AI6gRMffSaOt1TyLEzpXggieY3GpjyzyI46KHN6qjqTI
	 lK8BdTCUcBEnZBRRUS+CU5EDcS4+kSXGJ7xmLwFlyvtn57VcF5epimezyW1VanRrD8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796815213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
	b=nuLnx7UXFsjQCvGQMbIFLIEZ5SmS2GdRtdnZBnmdL8R9iUzBUovkVzj+2krq8Su7SuWO
	 N0Ma9BZrAlRuQYJhTBOjownCF8DIn29RwKDeHdHp44W0uFMraYJgtqyzuNSiBKVCqwhox
	 KqukuxAt2D1K5SNcJDSmXIT8l3HEkgK9fEm8bprInR/GMgAXKq/4OEAmNZe00PeGk7rvv
	 5BEfesTUQOT+F7jvwtd0N4wumFuh2JHyDJXGn+LQkFPx58VT2j0vFqA3K9cfxBg2Ziche
	 ojRAUeW4ckpY5T1XHo5kf5+A8/yOty4jIFm2VPZA2ZsFmbxfgIGTIXcEDx6UyPF+uQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796815213;
	bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cryRus7QL1wjqr1N3h3yisnmWCo+9MTHDQnULv/JH6k/VE2peH0kziFYQwAvQ4Rh1
	 uhvzakHFfmjp+m521peYSm4elhy90IYzmyEaVwDvrXml40hY791UZKUiOzlGRh9jIA
	 WTYMwZgRpYTTganOuz+14isZzfSypNteft2ZVwG1Ni5SYRGJZOhtJiKHqMGMFDK7P8
	 pJlQAaocZa74ffQma0IkWj4TnvcdBl8qskOm9RU171uEonQTTDiZH9GybJOgnkv88k
	 ICpTP/JCBTMzINJ27w2/08iso/kacGyg9CMNwG4cTUtLBzN6BIUlwVm5QpM2YkAzwu
	 pQLscwNM1KFLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64C144051C;
	Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B1409E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5129D400E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f1kyBJ5X1mWI for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EA33140076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjzjUK19
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EA33140076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815210;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
 b=GjzjUK19d6kFE/QP/Rrt7cdr7qookgED+n2LocSWYDkBLWE53/NI1BFef9o4K2u2bu5ChA
 EoQwl/Gj4YTB5z3ygSc/vdKA01hsB7+IkwGtpD0MJxuCMCXvWcUfKSCyOFLcHc/K9B6W2e
 5acmI8xpZL0LAxD2hyt00gMiIW62fHA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-578-STNX-3xCNJeai113BJsh4A-1; Wed,
 9 Dec 2026 11:20:03 +0000
X-MC-Unique: STNX-3xCNJeai113BJsh4A-1
X-Mimecast-MFC-AGG-ID: STNX-3xCNJeai113BJsh4A_1796815202
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 217A0180886D; Wed,  9 Dec 2026 11:20:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D7C0C195605E; Wed,  9 Dec 2026 11:20:00 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or
 global reset
Date: Wed,  9 Dec 2026 12:19:53 +0100
Message-ID: <20261209111958.1145471-1-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256166@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-2-poros@redhat.com>
 <sashiko-outbox-256166@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: tnhvcufo6OG9tgPPOKcUWnfy_5mfSy_Gbb-19380eEE_1796815202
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 10:22:01 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Is udp_tunnel_nic_reset_ntf() called too late in ice_rebuild()?
>
> Earlier in ice_rebuild(), ice_load_pkg(NULL, pf) clears hw->tnl via
> ice_init_pkg_hints().  ice_vsi_rebuild_by_type() then replays advanced
> switch rules via ice_replay_vsi() -> ice_add_adv_rule() ->
> ice_fill_adv_packet_tun().
>
> If any VXLAN or GENEVE rule is present, ice_fill_adv_packet_tun() sees no
> open tunnel port and returns -EIO, aborting ice_rebuild() and leaving the
> interface down until driver reload.

This is not new. Without the patch hw->tnl stays empty after the reload,
so the replay sees no open tunnel port either. The patch does not touch
the filter replay. It restores the ports for the parser, which is the
case from the commit message. Replaying the ports ahead of the VSI
rebuild reorders the rebuild and needs testing with offloaded tunnel
filters, so I will send it as a follow-up.

> [Severity: Medium]
> Should this check !ice_is_safe_mode(pf) before calling
> udp_tunnel_nic_reset_ntf()?

Will add the check in v3.

> [Severity: Medium]
> Can calling udp_tunnel_nic_reset_ntf() without rtnl_lock() trigger a
> use-after-free on dev->udp_tunnel_nic?

Correct. utn->lock does not cover the lifetime of utn, and the stable
trees before v6.17 still have the ASSERT_RTNL() in
__udp_tunnel_nic_reset_ntf(). v3 will take rtnl_lock around the call,
the way i40e_rebuild() does.

