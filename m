Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37DF606A699
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Z5OkJIU7;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YXPvteIz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE04640526;
	Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b7PicAkVrdt3; Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AAB340543
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796815214;
	b=QS5sZrjTBbihWPSOp46pWCnVhnmW8vBaQo6EzVfGd0YFoMq3DgZZfiX2GKNKoyc4tzGs
	 ziZpDsfhQV/PO8h604sAwkSUSjR8+vlHHxhf3/nIUk/vocMcyF7UkNIEkqo05ecGBWSw9
	 Iqf4TFbxM+X/3eCodDUY0DPgWZzh/wumIcwfZV6m8aoY2rbxMvya1cebsoQNl+ei0E7Q+
	 fIN8GGX0UYvvKTErKWwqeu2kMGzbA+OQ/Trls4A4tv1DVYXrUqmVUNEUBylcQlS88fW6C
	 EFkUB+le/a+Fn8zjaOUZatW/87RBlmHv89pUyqy69sRz0+LagjHJL1T0P34NgeuHD4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796815214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
	b=pEXWH9bh1cF5h9PH9SR0g3ts3AaGB2F87N/t827LHY9uHHJHVXg9A0dIDVg59i2FjVEq
	 iA6PboYUEVMx+0dV88xd9RFCioC/LN42MD5hUxQMFymyqEE92oCAugIiiGeGDeNIkfI4D
	 C7UUnhAkgyT5+t6alg6VzHfoF65AwmnWwJ0rbBuwgPUBZiY3H8WJs2caYTb4PKzJsi0+p
	 9GVQ8iRlz92pZoU3RWcRMx0++w6iCuBDpibSPtwvwZgomiUafJnO5bHh591wvM6e65Akj
	 RRXDycSq6U9u/yJDrY5LCGRxatsJ8BfH1tE1qk1jp1YgBZwdAjcwoiYF01tzfcy7I/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YXPvteIz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796815214;
	bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z5OkJIU7GHeN3vqT2RW9G7htDAa4cMVLGbY/aSoLw8EznJYxFPqKDp8Km1JutbOcZ
	 TRydvxvhLfzzXD88C4naEwEocpPGZboSg6YObrOpSVYqOQ14CXcwRlnzgPBJbU3oSl
	 RxhMu44R8e2O9ic1MA1vpWmR3Ft3SBsToRkdEYe8C4yDXPPMFE+dEKgPLz0j3nSWkX
	 7VoqfjiidOQgqYVUGufHVG5F4Zwd3QqZumFvdEFz0MHpT/qChWQlE2/H1gKSrg9BlV
	 Fq5qAWdTupnvO5EYsy8xVqUOkWK7ixRDRsitm53hjgU+Fot+MKg9BS/aTB7ycm5b7m
	 +degnofb//QCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AAB340543;
	Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 80CDFA14
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 669054051C
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7GZ4IHmUL1TR for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F2C44051A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=YXPvteIz
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1F2C44051A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815210;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
 b=YXPvteIz1iOixPRdbE9PVRila703a0auGF4TSAdhfPa4mU34tk/qcufzY0LNjIWUZL1tte
 xjXK4TADPQWlT6LekROulCoOhnI6MYRxC8TQHSlxtC1EGmzd4eVzwRJR9M5fTgS4tmEoU/
 MM9LbHyH2NkfcHub3WLF+ajjp1BPPHA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-21-kfk4aslJMIm-zxDl0u4PsQ-1; Wed,
 9 Dec 2026 11:20:05 +0000
X-MC-Unique: kfk4aslJMIm-zxDl0u4PsQ-1
X-Mimecast-MFC-AGG-ID: kfk4aslJMIm-zxDl0u4PsQ_1796815204
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DFC8518015CC; Wed,  9 Dec 2026 11:20:03 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 92550195605E; Wed,  9 Dec 2026 11:20:02 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a
 netdev TC change
Date: Wed,  9 Dec 2026 12:19:54 +0100
Message-ID: <20261209111958.1145471-2-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256169@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-5-poros@redhat.com>
 <sashiko-outbox-256169@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: xnyYUBPDUbeiFnmdVCsAXb-SZkAyYhRPvEHME94C6ps_1796815204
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

On Tue, 08 Dec 2026 10:22:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this race with ice_vsi_rebuild() freeing vsi->tx_rings?
>
> During a PF reset, ice_rebuild() calls ice_rebuild_channels() after
> ice_vsi_rebuild_by_type() has dropped vsi->xdp_state_lock and rtnl_lock.
> ice_rebuild_channels() then reaches ice_vsi_cfg_netdev_tc() without holding
> vsi->xdp_state_lock, rtnl_lock, pf->tc_mutex, or rcu_read_lock().

The race is not new. ice_rebuild_channels() runs from the service task
without RTNL or tc_mutex, and it already walks the Tx and Rx rings of
the main VSI in ice_chnl_cfg_res(). ice_vsi_cfg_netdev_tc() was called
from there before the patch as well, the patch only adds the loop. A
mqprio change during a PF reset with ADQ active races with all of that,
with or without the new read.

The ADQ rebuild has to be serialized against ndo_setup_tc. I will send
that separately.

