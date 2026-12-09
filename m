Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEABB606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=C6dnbgyP;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpw59MDj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8395460879;
	Wed,  9 Dec 2026 11:20:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WrXT2Y3FE3pw; Wed,  9 Dec 2026 11:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02D6A60860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796815219;
	b=T6e9mazZLK5Qxxdd+nY2M7zBvsdIfeBU4O9VLVJu6CfhKUyUC1/3wplZviNwtZCp87Wd
	 1IExPFVBolqK6db1FhP1LNzb0YSQalt2n7B9i3XmZePjIcr+2QmbY8euDo49RUhKuh9Ii
	 qi66k0KBCWHD2eo4Zz/bTPobSMsEa+OTGQVplX7VUHU9TAX4hF1zi7C7pEdh3+I8ljplG
	 d/IXjp1OPAdnbMfcqfPDSl0UQJXEZY2uPC4fJEgU/8QKaitCc6OGXFTlsGMOvxyOkibhc
	 NoeeberS3QqLwVL14TGs7ye2Guh7jmzEQquNBv1qGdko70YA4m07ox+3HnTCZjpPWug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796815219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=aFa1W1E0xi+f2ecpv2qVh9S7QgXkXnn54l1+V5tTvq8zsGV2JPtt8elyjAg2Z47dViDW
	 oMpVLKzXrNmAKcTC4fV5qnF77Yk8VcSIDNg11HM7DhjH6n4PcJg5gv0MLUpdc/T+d+mTA
	 TAGzllKs9i861LE/5SFaK5K0O8eNf5S5ajgMFCWZRpcNM9czAzbGh88N/rFnwzuTOX8+N
	 tBePIY/kNUix+xe3hOmADMrW8j/8zHWjjLdFybdhO9v5nwlW4i74RP8RBlMdLKpF600ef
	 HKdLcXa/iXvCzrcf6tz8OjBoZBs8O3Vi2VGpM/RgexmxanV19GnzGbOs21f9mHQZbww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796815219;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C6dnbgyP/6UVRJ0P4RHSvYFGHtyhlH1jFb+FSGSz7lYOVk5Zyrzcxgpd4C03Mndfz
	 W8msAjeekefsFrrfClW6q/OWQU5iWGBZPpqsPw+hVBI1nQLUp89wP+QRshl6BOv4po
	 AIiIIQKN3HZnGljvMmm/R+AZpQVWrvFmTZG0TO/fEZo0vJWeFC4wiEW5wMx9i/C/q3
	 pjwsVfKVrW6MzRrM9yKwYKcT7jSplrFRx1SXDdpFgQHhtPbTbeJKgKE1Af+miOv7KN
	 6ovBvHk6GVO0Fn0glLADqizMGE8eEsPt2jZRDZxH8pRjugUcFHRbnxGM/r+ELboXaM
	 Ectqwt0aJ2lNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02D6A60860;
	Wed,  9 Dec 2026 11:20:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8216C2FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7484240561
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oyfm5KyVS-Vm for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:20:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE4D140557
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpw59MDj
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AE4D140557
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815216;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
 b=hpw59MDjlCEkMBXxSLpq0XSCKtaiJ1/gZ31gKbOVDsf4u6w1jldbjFufIzUpxjImcJUsJl
 LZh9gzWop+A/npYBpPRCFI0m6P2OQtrXLlspkVB6JrdTL82j2U2LSyHUaCOxAzbmgQqIaV
 wEiyzN5vHp75kxIc40dNn707vbTDm0I=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-UxUKal15MCW-UrqwBXZKyg-1; Wed,
 9 Dec 2026 11:20:10 +0000
X-MC-Unique: UxUKal15MCW-UrqwBXZKyg-1
X-Mimecast-MFC-AGG-ID: UxUKal15MCW-UrqwBXZKyg_1796815209
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2737819D2598; Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D9F84195605E; Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
Date: Wed,  9 Dec 2026 12:19:57 +0100
Message-ID: <20261209111958.1145471-5-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256175@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-11-poros@redhat.com>
 <sashiko-outbox-256175@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: jz5Wlpe2kyuYxgAu-wpJ1FvOq3fObQnActdjMslPQ2A_1796815209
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

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to plain
> u64 introduce 64-bit load/store tearing on 32-bit architectures?

tx_linearize next to them and all the eth_stats counters are plain u64
and are read through the same ICE_VSI_STAT() table. The four fields now
behave like the rest of the VSI stats.

