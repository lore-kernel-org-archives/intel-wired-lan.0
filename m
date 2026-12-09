Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C30606A335
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0IGtx+T+;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejADHuhs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB0DD40550;
	Wed,  9 Dec 2026 11:03:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DYHMx3xXEI5S; Wed,  9 Dec 2026 11:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F43440543
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814197;
	b=oZnPbyZynhY9IfIUQBJW/PEAgybmjJDSIgSzCtulcxXtlJbK3tQgUNWn9ovZdiEMn0vD
	 3/UCNlIM8Df5gSOKFLtj7WTzFD3xcF4oXMnJCebZ7BnUgf4EB7Opeqa5k5HwdKEW6C5ld
	 MwcI69oCrzTkkTqnepWpr5I8aDSaehVSqvLx5ZXZJRbTf2CESEHD7nBoJDuvWu7pHY5Sy
	 ypvUkbJSSWLscFnsFUgQNwh98bZ5REV4A89coeEqJ5+V9mRhd9rksw+KLI7jci5OtoHc0
	 Suh0poi5LykIuEolo2gYm5xSDkmeZTKOdx5wnodZ/82TAJ73kX3tMQwcTGNj62rcDEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
	b=Hu9DUIlbXuWAXSHg2wXuLy9fzU/CwNKA2cp/yktNhVj5CPy9UjTvIMO6YnW9HH0PTht1
	 5BFCUXt+GR1Cm8pazPwrevvydtk43YYNqJiae3Gcpt17XGlH3y5/peUbsDLDObyk9sCCo
	 vAIoO2zNqHNOMWdlfjl/Ig2e+3zSwYpj6u4zDz8GYLTWvz9ipi3Q/79vS5yF1qVuvX0Ww
	 VMhnBD2QCj72Y3uAoy+JrrlEul+CPduXOrnCpHakkAEweVHFxancpGnyKEjTiMEQ5Un5b
	 x7d4fyeSV0bU/WTNGw/7pQMmlACpa/Y2NzgkpsehD+QA0HWRd4iIcqswbGo/gz+JriA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejADHuhs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814197;
	bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0IGtx+T+2v/EYevHb9vEwTBUXkEBXsbuzyzwXI3Q3a3cwILnkXzWe510jNn1jWUCp
	 dfASnrGD6XBWHAGxlfcpAcLKSdTdYK3SQDJcL2+6Td+Z9Rh9S1+qWEhEjVrlr+BXXm
	 1uA8D0t3HAKaEWqd335FPUNv7cgmIA5SEDyURvi1yx7jFj7v6j9M17EbEtY7MVMvr6
	 tgJaZRMEfMPkJBuJvkJ7IsRQBlBCHt2KDapHSRC8Ut215eU+9/UWfeUU++EXsxzuLL
	 umzpFK4ac0l7Jn+E/p7IlQtIzLL/+yoD1YTYekj4xQXYHI/McFlRmxU8vsL4U8b18m
	 b84Wbp6rifo5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F43440543;
	Wed,  9 Dec 2026 11:03:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 720D09E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 63E0440543
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iIGyKRPa9LrN for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84F9340478
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejADHuhs
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 84F9340478
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814195;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
 b=ejADHuhsjIm3KxY0pDkCBxxwjC72coS5xlajTZ92Bj4On81tJCU0xy8/QUaBItJF9TmDhS
 +mbJEqSlXpMKUTrbrIK1jTAjyS0CUxI5hTqejevHdE+Qy5/+afYfGKEyB3Zx/4sOF7Rmb6
 Kx+Pm2lQL2nhPSXcptV2NIymNfaMzPk=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-111-oRwTcmyLOLa2NGQhGZ_nWw-1; Wed,
 9 Dec 2026 11:03:09 +0000
X-MC-Unique: oRwTcmyLOLa2NGQhGZ_nWw-1
X-Mimecast-MFC-AGG-ID: oRwTcmyLOLa2NGQhGZ_nWw_1796814186
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AFF4E1831375; Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B7A1C19560B4; Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 alexander.nowlin@intel.com, aleksandr.loktionov@intel.com,
 ivecera@redhat.com
Subject: Re: [PATCH net v2 03/10] ice: stop the LAN Tx queues when
 ice_vsi_open() fails
Date: Wed,  9 Dec 2026 12:02:40 +0100
Message-ID: <20261209110246.1130521-2-poros@redhat.com>
In-Reply-To: <179676855916.3148.3638883000079068740@kernel.org>
References: <20261207102028.1027184-4-poros@redhat.com>
 <179676855916.3148.3638883000079068740@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: VlhIv8I_PQ3gC2hH1Gv2H0J3F7ZpNqie_3COFlRcLZs_1796814186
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

On Tue, 08 Dec 2026 22:22:39 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does ice_vsi_open_ctrl() need the same fix? It runs the same
> ice_vsi_cfg_lan() -> ice_vsi_req_irq_msix() sequence, and both of its
> failure paths still skip stopping the Tx queue:

Both ice_vsi_open_ctrl() and ice_up() return from a failure after
ice_vsi_cfg_lan() without stopping the Tx queues, and this patch does
not touch either. With a forced failure in ice_up() on E810 the next
open fails with "Failed to set LAN Tx queue context" on the parent
kernel and with the series alike. I will send that as a follow-up.

> [Severity: High]

[...]

> The ice_down() call on this label was already there before this patch, but
> the new unwind now depends on it. Could err_up_complete undo only what was
> actually done (stop the Rx and Tx rings, free the IRQs, free the rings)
> instead of calling ice_down() on NAPIs that were never enabled?

The label called ice_down() before the patch, so a failing
ice_vsi_start_all_rx_rings() ends in the same napi_disable() with and
without it. With that failure forced on E810, ip link set up never
returns on the parent kernel and with the series alike. Unwinding
ice_up_complete() by hand is a fix of its own and I will send it on top
of this one.

