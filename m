Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E57B606A33A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EJRtpRAD;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gi2JPh28
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D0C38087E;
	Wed,  9 Dec 2026 11:03:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hf7V8Y0f1lB1; Wed,  9 Dec 2026 11:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC0648096E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814187;
	b=Q8mMSz8PPxxgig/KnIm23CEoOmD0GIn3nZjKLZEdQNy2PPpZpvUKzPbZFieu32wPUn35
	 Z3bJHHpJ33W4ft8WE8ih92I0anxJPDABYNer/jPI8+MMte1kv9JuHutzyKbrGroVAmEHe
	 44sij6pxwjcll/dewYNxwaRA6Wt7wHSy5EVaXv3IpjdDoVA2h8QYc4nEoGwojSd+4TrIM
	 VZfpTQJPqfhCRqT4IGUq2HOm6M43GMpCJnbewUTmhLlcpjQr7MLIITHMMcoJxLFOLJbkr
	 6CV4VVQGiLVX3DTkguJSoLN3EEIIR4Dfw2XYVcDFOxV/dumsCQXHu4krJ3mMwGYPT2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814187;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
	b=dEnc6QpdrhZlcU8UMTor2x1sruPwIoTCBhvAU+gTf6ztXiiJNvz9wZkqTzK7C4lTfd5d
	 D/p9qjkUOKAJb7vcLknPTdxTlsQWJojTyKo6Mgzc4WnpBGFxb1AEpS4NIsuRBmx1XY9Cn
	 KDel3B0fZB8U18/X6bb3Ky9QvTqvpKalPpyHFuom2CtdN5NhQPQ5doeR9rC7Dl556eBlu
	 3plrXV7Xy5Lb+UCwviz0K4quEQmFk7tTCvhW+30AQem1y7fXhEdcNPl8xQh4CQuLQB4Dj
	 IP1z58yIz2+Aa57yqw2TOVKoChBZGizhIUAmVBJ4dTjmihLg6tp1/bTY7klbm2YJ1XQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814187;
	bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EJRtpRADcGf4tAnPEC3PLq3lTaAcV45TWE9tWKQAKMwh4iGvoSFOmTz0zdD7zbfxa
	 IoMFwtHuHpLGDSHDLCHDRQJOqTcEQBe4/Sa27x4eqlLVrOnUNLjN0mye4B4pi7V85W
	 Tov5T5E+GD17xk/HyLBNfGHkiNkq3nvohI7ZyDQtUaCVmX6K7/Ap1TkrI1wZ6sVBk/
	 h+aSL/5Apz5s6lXixLrAscMjYyRnTfId8uvxAJQbhQBS3kS4zW+v6YZS5tiyDLoopE
	 /vBkd6n4iJKmWEbMKBFNw11RVKgxy7ENJPU7mA6PgefcCY7c6KH1T5Uw9K3TuLDS13
	 e2LnFVrUuBoFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC0648096E;
	Wed,  9 Dec 2026 11:03:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E0BE09E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C6F45606CF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01ElgvJcd7CM for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32FAC60668
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gi2JPh28
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32FAC60668
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814184;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
 b=Gi2JPh28nhDnkquP+2OaCBcOm91PidlOs2IVvSI8nW7Ztm4A5+ik5GSG48VBUze2xLscmX
 gcnMynEK3NRgBtWj+54LKQz2SHGIl6A6LfmybnkVrvjOaWSLnfdE2bftbZK/p8W4vQqWT7
 jBzTc2qU1SU/obPZlvwC1vViM0M9lWM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-518-SANqUpQ6OQK5rJHfBrzG2w-1; Wed,
 9 Dec 2026 11:03:00 +0000
X-MC-Unique: SANqUpQ6OQK5rJHfBrzG2w-1
X-Mimecast-MFC-AGG-ID: SANqUpQ6OQK5rJHfBrzG2w_1796814177
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4A5391800BC3; Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D31DB19560AB; Wed,  9 Dec 2026 11:02:48 +0000 (UTC)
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
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or
 global reset
Date: Wed,  9 Dec 2026 12:02:39 +0100
Message-ID: <20261209110246.1130521-1-poros@redhat.com>
In-Reply-To: <179676855713.3148.7556078167147902437@kernel.org>
References: <20261207102028.1027184-2-poros@redhat.com>
 <179676855713.3148.7556078167147902437@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: EbRBYsopbGu1_gYxo7Rxmue8GTTAKe14eSvVQrrJBBc_1796814177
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

On Tue, 08 Dec 2026 22:22:37 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this call come too late in ice_rebuild()?

[...]

> The same thing happened before this patch, because the ports were never
> restored at all. But the patch is meant to make tunnel offloads survive
> these resets. With the call placed here, the configuration that uses
> tunnel rules still breaks.

Agreed that this is not new. On E810 with a tc flower drop rule on a
VXLAN device, a CORER ends in "replay VSI failed, error -5" and "Rebuild
failed" on the parent kernel and with the series alike. The patch does
not touch the filter replay. It restores the ports for the parser, which
is the case from the commit message. Replaying the ports ahead of the
VSI rebuild reorders the rebuild and needs testing with offloaded tunnel
filters, so I will send it as a follow-up.

> [Severity: High]
> Can this race with udp_tunnel_nic_unregister() and access a freed
> struct udp_tunnel_nic?

[...]

> Is that accurate? Commit 1ead7501094c replaced RTNL with utn->lock for
> serializing table operations. It does not seem to protect the lifetime of
> utn when the caller does not hold RTNL.

Correct, and kernels before v6.17 still have the ASSERT_RTNL() in
__udp_tunnel_nic_reset_ntf(). v3 takes rtnl_lock around the call, the
way i40e_rebuild() does, and its commit message no longer has that
sentence.

> [Severity: Low]
> Should this replay be skipped if the PF fell into safe mode earlier in the
> same rebuild?

v3 adds the check.

pw-bot: cr

