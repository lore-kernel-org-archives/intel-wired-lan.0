Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93339606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yk4Yd3OO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXriw9FW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54E2C40C39;
	Thu, 17 Dec 2026 10:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjiF4h6T7LCM; Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8900C40C06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503044;
	b=MsAe6YpH514Uz2h3142fvlEyJw2LNRLJAHN0bNNZFqV81uWZPMsM1MhWYYEbGEUTW8/x
	 N4fUxyLuoVTEHirEzJ9tOLYTRwopk8J9aMj8n0Re0ZGjEZDr9fgL+koYnGzuh6W9WrkZb
	 iWXPFWopIdG8dT/Lwhgoku/6sASRUqg3OzoEqHzP7AIz8JWUj4x42DZu3GTDVkG4ZlVZN
	 +cNsn+j7I0Bc4G3DCYhyU0uAo3QDP+12diDUurmvqLQ9Jbbr1Ef2KS5yaNs+ZM4ZXiFuy
	 OgEd+HlbhXok7rZW+fvCo0b6+PcoH85r65n+4YwrdxYe/9pR9nTYseI/DyOqI34ZD1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=/5zqGSyrY/Ure8/Ui/U8Nw4CZVCWwRsH1hybmGtg+kI=;
	b=MscGE4qCfdmDFC/FvOu04ITulEF0dZ+wUOEBVs0EjH3EnSV+jqdgBGKz5wtTh6PjYf3s
	 6WZtyIUKfJM0lBGphZQc+Lb5sIyBtuOja/qQOUI9UNAgaJ6/VF1iqBY4SFqa1lQEXZ3o+
	 S9T/i4JhFSuDvCVNCc7jFtKxGIa78um9as6AIQcN57gptfohkhHyslc/elLpAuEr2u/lr
	 ipM1OQyM1+Ei3FvHHZ0Uc49DStuNiwXhoqA9hs7bfVkQFz3WbCXjU5MF4jBPxTE5AfrW5
	 71bm1OY88RAuPbPEzxRA/yf0qnLMbSmPx9fMcpILgA/v4vBq5gIt9TeVQMgFeItCgGA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503044;
	bh=/5zqGSyrY/Ure8/Ui/U8Nw4CZVCWwRsH1hybmGtg+kI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=yk4Yd3OOXFvCtXehzn8caJYnJXMUE1cj2PsA8Cxizr2hsiEtvdkn2+OfibFG3DC5Y
	 U7+Li5SrTjTVdjr5lvmvZNC1gruOl9H7kzuXSfdU5uwUtIOG9HxaHIha15c0MwQVRd
	 Pa3mM2+QZAUB88EGBmpfAmzGYrDQ9/4weQoDR0+da+Rd8LGSltUZpL/hDOzN0NrYIV
	 HiZxy/8txGUitk707VQm2SkUIzsu06BY6ryziK7cAkyKu+599y2B6lun2BtGJjzZ0W
	 tJL05xs9qjGgHfHtnLff0bY1oaYSSN2ebBQ//mwqmTkbpisk7CdcyAhDGz2R4ji0ZK
	 WaH9AWbdnHrsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8900C40C06;
	Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EEAD2111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CCD4760EE9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MFQgjbvTLpjx for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD75760EAA
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=UXriw9FW
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CD75760EAA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2AAC640D6B;
 Thu, 17 Dec 2026 10:23:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE59D1F00936;
 Thu, 17 Dec 2026 10:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503038;
 bh=/5zqGSyrY/Ure8/Ui/U8Nw4CZVCWwRsH1hybmGtg+kI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UXriw9FWJ576x4fGf0pOQiY34ML/bXaNolJAry7lTfoBKQBiUziKNI78yB0YdUc1M
 eVyrkjlbu+zfvVKttjT43yXOlIIXTjD6Il1AY4VhJTB77ooPs9zWFr0kN464PYN3+j
 n/l0OPv1DYYozbqErvhKEjdXBFg2KAFqIXqPX2eNaAAg0dmC39vliRkoyD0v54UQme
 M54Z7NWI6P1Jm2e1Y/JaQhVSeLEPkHNqStble8l5gBTT13KWA0FrQQay0Kk3W80z49
 kd3PhlLdKYNrYENHuvFo5zieLCFKss2ZnOg2MIwm6Hh5tJATbAtoV1OR4OqLocc/KA
 EULgYq4Wwmq5A==
Message-ID: <sashiko-outbox-275022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 04/14] idpf: psp: add psp offload
 initialization
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-5-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-5-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:23:57 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: stale adapter->psp.enabled left set on core deinit and
  reset errors
--

commit c4743831ca58645953974876d74af22743bbb7bd
Author: Stan Iliev <stani@google.com>

idpf: psp: add psp offload initialization

This commit adds PSP offload capability negotiation in idpf_vc_core_init()
along with the adapter PSP state and device registration helpers.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/ne=
t/ethernet/intel/idpf/idpf_virtchnl.c
> index f11751d7b0630..68ca83c4bb431 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c

[ ... ]

> @@ -3182,6 +3187,8 @@ int idpf_vc_core_init(struct idpf_adapter *adapter)
>  		goto intr_rel;
>  	}
> =20
> +	idpf_psp_init(adapter);
> +
>  	err =3D idpf_ptp_init(adapter);
>  	if (err)
>  		pci_err(adapter->pdev, "PTP init failed, err=3D%pe\n",

[Severity: Medium]
Can adapter->psp.enabled be left stale as true after core teardown or a
failed hard reset?

idpf_psp_init() sets adapter->psp.enabled to true in idpf_vc_core_init(),
but neither idpf_vc_core_deinit() nor the unwind_vports error path in
idpf_init_task() clears it back to false.  During idpf_init_hard_reset(),
if idpf_vc_core_init() or an earlier step fails before reaching
idpf_psp_init(), idpf_is_psp_ena() continues to report PSP as enabled even
though the core is deinitialized and adapter->vports is NULL.

Clearing adapter->psp.enabled in idpf_vc_core_deinit() and on the
unwind_vports path would keep it in sync with the rest of the core state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D4
