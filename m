Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5D7606A335
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MpBU3WT4;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AjiKIZcs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E520F8087E;
	Wed,  9 Dec 2026 11:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BO96bHzvjej2; Wed,  9 Dec 2026 11:03:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 565E28097A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814206;
	b=qOrGQVygkixSBnkjBQbT/GmxEfxX2nbInUdQGYH/CZcC7m0Po/zQSjUJ2ZHONYHUMsOP
	 lB0YcFtOxzk8Fq33Xmts4WAtMX2nqO7IkPPig+bObaDxtaEs9Z4nFywA8olwWCxI9Narv
	 0rsxKIIESrmZO+qi/h7AUuTXGnQCpIh02lirEqcKAHxD0PndTwoSSCLYqhz1tUQI7/wv9
	 T26YqnFewoLFxfeKRj/laSs4Qr5pGwDd9IWXimCKw05IuBFH+qdvjtoTLcX71Nk1d/koD
	 yf+GmUsM8kCoWCA8+H3IIkKH1LdpcBe6QN8mSUPgWu/GfzgDPaVIFddAhbXSSNeYUjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814206;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eihUeYAb/XooLTjNDfaKLPjTdLMk9O+8QltpdfMlMRQ=;
	b=OQLpsQcrCXgMXfruXlx+YfFmhtrdiAqori7AbvRqmxsjLM5JsUHp98FMfXgWVDtCCDn4
	 n42SIezEFL+11Gx2suwnksQ31Gvq9p8fB9YysXzUh9XObBZCEjKbLfhqET6v9MZzpKUnD
	 j6+4CJgXXvXA8C7k9R+3+y71fatOubZsLDmL5kd77A7jtTBRpv1tNTdu157XRNcWUbzkE
	 3nidzft4Y1dryOiAQAeSfyRefJhw7hDAxHKhlTpWHU3Fsk/Ak0nFUlsA/zMX82uYWdZvw
	 94oZ4p69P0/1f7Efqx6iBAIT2AdmUR7okfujDrUQnBHPLLm9eoseOViKgKr7AoFiJpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814206;
	bh=eihUeYAb/XooLTjNDfaKLPjTdLMk9O+8QltpdfMlMRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MpBU3WT4rWhr8JBSM3jmYKUVImz4V8JdRzNJ57aCK6cOpQ2w9zaCueNlX21cFmV+c
	 fWHfcZWz4oiXu9lFEu/5K1MlUEVYemQ3uOv3UEAdMMf6m4ZauutN39FItXEo4cbbHf
	 P6IlIidNuHxg4jqhCuvPeHjaZ6/62b88GquxMGj8kt7ctBpDOB84l7RgjV9PZWaj4d
	 1SlqK/jO0bhcAruSuEdfreUQy/r/BhOUrWF+C6BeKII7KwaNkVDbh4YGWQPZ35p9z8
	 fNmJqP94HB5XjurYyUlPrKzV05+jNzrtLpIJ0E/ihyxoRIgdRXe6IWjkBdDbSbg/Wz
	 dVPWYcRLI1eiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 565E28097A;
	Wed,  9 Dec 2026 11:03:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C78929E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B8EFD400E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F6EnK9CzYlbG for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D39C840076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=AjiKIZcs
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D39C840076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814204;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=eihUeYAb/XooLTjNDfaKLPjTdLMk9O+8QltpdfMlMRQ=;
 b=AjiKIZcso9OhnIcwe9EYkRV5KPJhOPY5PiIr3H8frAvGi3zN+n0r5UrO4ADR8HnJ74WY71
 BN8vwtN40iLl+PkWpehpB6mE5AqeNOs2jtEkQUrYC8HF++/S7iRKvgKtvctxpIspR+6+0d
 TYAFG8OEse1zAxfRTGKbZXsHOceMyp0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-654-bQGRFDKaM5mjO5PNvyw_4Q-1; Wed,
 9 Dec 2026 11:03:16 +0000
X-MC-Unique: bQGRFDKaM5mjO5PNvyw_4Q-1
X-Mimecast-MFC-AGG-ID: bQGRFDKaM5mjO5PNvyw_4Q_1796814193
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D5F271913F23; Wed,  9 Dec 2026 11:03:12 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 027B119560B0; Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a
 netdev TC change
Date: Wed,  9 Dec 2026 12:02:41 +0100
Message-ID: <20261209110246.1130521-3-poros@redhat.com>
In-Reply-To: <179676856117.3148.11295217091039416316@kernel.org>
References: <20261207102028.1027184-5-poros@redhat.com>
 <179676856117.3148.11295217091039416316@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 96K4Hpx1RrVD1ypUosDcOh9osRBbkPqia1Kf9Uivlf0_1796814193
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

On Tue, 08 Dec 2026 22:22:41 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Clearing the bit only helps if a Tx queue config runs afterwards. Is there
> still a path where ice_vsi_cfg_tc() resets the netdev TCs on a VSI that is
> already open, so the XPS map ends up empty anyway?

Yes, ice_rebuild_channels() after a PF reset with ADQ active resets the
netdev TCs on an open VSI. On E810 the map is empty after such a reset
with the series and comes back with the next down and up. Without the
patch it is empty after every open, so that path is no worse off than
before. The patch fixes the open path.

> Would it make sense to reprogram XPS after the netdev TC reset when the VSI
> is already open, rather than relying on a later Tx queue config?

That is the fix for the ADQ rebuild. I will send it as a follow-up.

