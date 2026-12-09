Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5285B606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IrP8b9sk;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xk6L5pMg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3589540478;
	Wed,  9 Dec 2026 11:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UdqF0ALF2T3C; Wed,  9 Dec 2026 11:03:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 969AE40549
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814211;
	b=dcJpw0OGokrC3ItZs8HpjN59agzhgYBF0HvNekc2DKgnwgNEz3i9p9Owv/LPhJNy+H8M
	 qwm6yghx1hBReD92QN81gYcIJHKtat9sJ0fliy29l+fztaf7iIyPT8qqX4xDkBuSt0ogl
	 p00iQOFAjAUTiQ7eebpkcwsbPRAlRzlDMpIHM9sy1M5oyDapcoKosXxhUGf1yzwZ3BwI0
	 4zBQfA6V3NnjgSXlD14SLOEswgu5SqIdOVNiaWcPITB82yxA6e6jWz48aKNHYAQ5KRTpR
	 Z3l7zdb1/d8pWLY6YOif9TIARaW3lhA5IETztsmzVssueRVWrCA03i6ZZ+TF7uX/nVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QsZmiLmqbKZv/7J8o9J+qnsE9c0xaIC0xoALyJ2gsNE=;
	b=o//7DihO7yXPeUez6DXk0qk5+zj//uW/ofUGwQ9OgtoF2unAiSLQrq7l9MwP+Tkl8Px8
	 yUPbyq/5xHgSrukYB8o/cFLTzuE0phvLxfolo8lUNAJgTSh3d4JZIUYbqxx7p8uyfeih+
	 xWhpAqB3S8ymR1UxmHFBDUFZG1EpKDF2KJTmCKlncwkDIu9JljYyBjj0At4DsApDqZTK9
	 TnjGIdbwekVlFaJL1URsN45ghh4W18hfdgKBwRQVYnLR+ldflMjfRwUCOsnZuxOC/HWsM
	 a1zZsU7XtbqB+iF6l9qLFkgQhV7J0Ks6Hv8SYN/OJvPVyuDNnM8vgWwH8TpI4IjFSTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xk6L5pMg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814211;
	bh=QsZmiLmqbKZv/7J8o9J+qnsE9c0xaIC0xoALyJ2gsNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IrP8b9skNAEY9aULo8BO7t6OGVQlKoAa2MOuyTeo+E5n+xzO+ujmNArXBQyD7gGSz
	 Yz/6yDrQiMMTTV+bzncBVIHVlmV55/oHrU3BwblcxdfmR5xoJ9KzyDf8KbE+F2F1v1
	 i7W/PIPoLXX+G9PuO2s0/QqhHw6nb5QLOfVOJVxGcQYnKt0jvRdHAbomfeKPUZXN11
	 D6CJkperwXh23RA+tuPlE08D2rEfbn9lk3I+hbL7dGqPsFfLxcHfitvo2I7mJSIs4K
	 NKtBpkhWRdoRHNOl9aZsf+VdJ0BdtEZ3nptEA/yKCy+O8BMCMrqleyjFBzk3QJITo1
	 Go6IoIlO01VnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 969AE40549;
	Wed,  9 Dec 2026 11:03:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 30F6A325
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2281A40549
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dh6xDPbnhBMr for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3F6F740543
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xk6L5pMg
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3F6F740543
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814209;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QsZmiLmqbKZv/7J8o9J+qnsE9c0xaIC0xoALyJ2gsNE=;
 b=Xk6L5pMgQBy3VqhEwd956fBQQdmaxjULN09LBUtlUEoWNXI+z7SrpnLkBsJJpPX0pgBG9H
 n9FPMJDN6yPwB0cIfhyi8LQvwEMIEZQsgQQUTxgtZp2ONWpoasncYbSDrM5C6t5V7ED7ie
 6HamHfaXCny1saYeAGIXh4DCK0V03xs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-96-vofIqwlfPNuVSgAjj7Vl6A-1; Wed,
 9 Dec 2026 11:03:23 +0000
X-MC-Unique: vofIqwlfPNuVSgAjj7Vl6A-1
X-Mimecast-MFC-AGG-ID: vofIqwlfPNuVSgAjj7Vl6A_1796814200
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1F7DD1831375; Wed,  9 Dec 2026 11:03:20 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4253019560AB; Wed,  9 Dec 2026 11:03:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from the
 response descriptor
Date: Wed,  9 Dec 2026 12:02:42 +0100
Message-ID: <20261209110246.1130521-4-poros@redhat.com>
In-Reply-To: <179676856339.3148.1381572734609643423@kernel.org>
References: <20261207102028.1027184-8-poros@redhat.com>
 <179676856339.3148.1381572734609643423@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 7xkRhaSiGFMZ0CtJwR89xepMI58fAAMtNTUEdKRrTjg_1796814200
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

On Tue, 08 Dec 2026 22:22:43 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> With this change, a firmware ENOSPC now reliably reaches the overflow
> branch in ice_vsi_sync_fltr(). Does that branch actually put the VSI into
> promiscuous mode?

No. It did not when the branch was added in e94d44786693 either,
promisc_forced_on leads into a block that only looks at IFF_PROMISC.
With the table full on E810 the netdev stays without IFF_PROMISC and a
frame to an address that was never added is not received, on the parent
kernel and with the series alike. This patch only stops
ice_aq_sw_rules() and the overflow check from reading sq_last_status
after the fact. The i40e overflow handling is left out of the series on
purpose. As the cover letter says, a full switch table on E810 leaves no
room for the promiscuous rule either.

> [Severity: High]
> This isn't a bug introduced by this patch, but it is on the MAC add path
> whose return code ice_vsi_sync_fltr() now depends on.

Agreed that it predates the patch. I will look at the locking in
ice_add_rule_internal() separately.

