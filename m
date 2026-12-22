Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B877606A336
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nomSxWNS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3AmD+KK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F1F180DF3;
	Tue, 22 Dec 2026 21:20:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hBcp1G-j4xbn; Tue, 22 Dec 2026 21:20:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2E2980E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797974417;
	b=oud25ol1gY2B0PPY7z7jJgMCrLKkfHvT9EnX6oY6HhfenmGpUOmRFr6pNy6mdzfj0aMI
	 CTX+prggoyIObKpf4/zV8a6iQ03NQmvkwL4nPgfXf3HorJZy7sV+SBnhXCgzJ9i/u0p2r
	 ExwdoYXwSfkQK1gRVCQTwbh2NfUmSdDwan2jGw0mzRlhXDglncYlHPzLjM5TzCUPqVy/6
	 ciz1CnwpV+opgR0ENw8e18bZyzpaPTKdkF+d41AA6s9OLdjJzwiWEQOY+hvn8ykXxlYcy
	 hj2kf9cx3SFVxJl9FJoNMiSWRfRO/nu5LLTWfOnpZ1WX7jpYKtF9+zvt2hITQvVfeVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797974417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
	b=iSCUVR7Y+u5TNOYIcAhGiyvdcGQnE/IEm6TcggvKZb4l80BX7w0MQIZbNjhQmbQWnlud
	 JwYFI7lu/t84wiHZ1pwg5i7hhG8PCg2btxNY3n7GK7lxecbZgMxH3MeCeUvGAU+QC5MxN
	 lXTbxrfwMekX/o5ivtl6MOtZPbZIf8fCgJ6iZJW2ljxRzynOnczL35UKsgf3wwt8NblUa
	 UZo/4ZJwqMP6pzR0+Sb8Q+/dAZ+IPvycjxPxEkUdA2r+2gqKWCBXH6krW9URsmfsRbr1i
	 +omoH+JNzhse9jGdr4LqH5LIKbQ+wiQxyN6t/uPgCUfOzCodnaAvumoty0MNwEkV9WQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3AmD+KK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797974416;
	bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nomSxWNSgh935ABi+S1+DYM/7j5w5iFidciU0CPU1huOQPaShBqUVwbaZfsSSALnE
	 Obx5AP+fBndp4HP1JBwOQAI5gp/Z64ftBJQGiENJpVpvIdXjnGol6c5G7tS1epp0zz
	 8ZxjDpxoEC5tDrb7n4HE8EXaHJRWTdiKpVAXLkJd6F3wcISkJ6KwjiZ3mqOydJyPQ7
	 A2Q7xsPFL1MGZY4nLOw/UUvgSTdKNwyUXtZKzJ/uC0pbuTTiqtGBVe+zBdMRo/yDfv
	 AbgUpX2haKvflo6xsyxoUjEHRXBVuTCUaF6qv7V+fif0Mn76ESQJ5Mkvr7u9ovA1oi
	 IPPnxeTk37rOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2E2980E76;
	Tue, 22 Dec 2026 21:20:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A296975
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:20:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8839780E76
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:20:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eWh9zdeQaxOa for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0D5F80DF3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H3AmD+KK
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A0D5F80DF3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:20:14 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-952863b7614so163156485a.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797974413; x=1798579213; darn=lists.osuosl.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
 b=H3AmD+KK23tnVSfR7Yqv9zwducdJGcjLi2YwCzDnSbRE0K0ZaAfTtZ1oYPUHOeXTAd
 1q/t++R6NWOe7G4LN5Ryi/DplV7QeVtUwPbH7wDocHoiXBTGGN8K75YqurC1MpAkgt8P
 wJUiSwSqjfTGUvID6DxalUnTEMv3aPapEA2Ddf86/9cTs/P7/Ct8YR7e0Tk0F3HkPrUW
 xnnCPfoTGJ3xA7fKm7n1F5FDkssAkZ4f6H8ypSugisR1+od1vDlGoZi+okIblv0iMaCL
 XBxF2zzXoN2DBkA3sgVssmqkJtVInWGIakDckUadkaLyaSHaWqviLYo3bMos19xl/Nt2
 77EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974413; x=1798579213;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
 b=zJNyLuVEW4S3Aj8GyG64dXuP2xCAxqyq/6HsvqXdq4GsilF1BnLqyC7S+GFnXrRiqz
 mjhMI9Hu+o1hqUAyFnBLiZlba3hcA8q6OQ8Y6rNf5O+fKBxp2muXaj4cD5ZcuqPateK4
 sAR+f1w7K8nd0oN+jE0HDnxH5IQZ3TcyVDd8Z4Q3DGgCMG77eFDIWtQL4myomPezrqS0
 FQfcQBy5FNXcTi+nVY9AN3VJqTfWdMULYkUv06WeFCsKxYmqVan6NcDddxiHE98cTHvj
 9ZS7h7nW9LNR/3P+mBWSCYK2yIMZVq6wYAiN28FdLVD61biNiAeaWjl/xVNvA37Q9b1x
 zKfw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZ6Z+KA9gsZn5XueFfavEEX7hLpgXb7DZco2heO0Q4Lu67uy7TQsZD8+RXBT8j2oX6Z1ZXQqh97nNrk29A1cw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE88gNfmEQzaNHA13kSues60Z4XDXLgdiLUVFWYnZOvd6r0z6kw
 NgcoBnR7McTA2Nq8Gxx4B9A7wjDdnNLcCisDvM2L/3Gzj/0gaREqhgpv
X-Gm-Gg: AZFdTZeRtWvEMBronrefiw1tB26lBE/EnkGIKg3hM0Ebr7V6RO1ohokXGxufFywIwdh
 JK2JAC8ivPM8kn+3qhHnjHT6hF0Ry8LfGM77PjF6nVy2HCblmb4kJ9Y1SGP9TdAdBFR/IplfL/c
 aswMvngKEHAOrKBgbh7eiS8UIx6lHmJmf6S0oG77xeZOa4A4QZxURUgzgAe+s1qhco8cSalYKmZ
 2Wi3NO2W8v9l4ZwUOMeCMhg/zz6aS06yGixRQakjbLUcbe9FCgrInr28Z3AXIPlMUOZCVsAnQns
 SZ9b0nYTV7QuAzc+5erwI0lB6M/FskAjo/pGLbR8ND7ICtE/eiM/zr+7pXua1d6j1nHLpOwIjFT
 TFEkc9j3pIBwyL02ehNDwQvVOgoRjP/+I1OruZsrs3UXC/B6htC0hGUObKz+KNsYn3HkD9kOuUR
 b0WTTahkXLqS8vjLm00aa8PF3Cwh65ac3gvsNIM37t8+XD9AqzXNUwkSv/5IDptf6BiWXVL6z1P
 nXQrZbBsTiIgYmGtEcY8O0HHWdZZuc05AzBAdiBolmN8yfbdUL7Vn/zqFRfiN3OhwzOsXCjRxSI
 6dLiF5Cwyufp0EFRKL+nbHtXpFgjglh5XtlF
X-Received: by 2002:a05:620a:2941:b0:949:744e:12f2 with SMTP id
 af79cd13be357-9562b554898mr623042685a.22.1797974413030; 
 Tue, 22 Dec 2026 13:20:13 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef2206bsm89795906d6.22.2026.12.22.13.20.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:20:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:20:11 -0500
Message-Id: <DNRKQHWRCCRG.3RN5I07X6QU8F@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 10/14] idpf: psp: add psp tx key state
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-11-stani@google.com>
In-Reply-To: <20261216102331.1525250-11-stani@google.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> TX keys are inserted into the SADB asynchronously: the SA index of a
> key is only known when the CP replies. Add struct idpf_psp_tx_key, the
> reference counted state of a TX key, stored in the driver data of its
> PSP association in a later patch:
> - idpf_psp_tx_key_alloc(), idpf_psp_tx_key_get() and
>   idpf_psp_tx_key_put(). The TX path reads the SA index of the key
>   under RCU: the key is freed after an RCU grace period.
> - The SA index is IDPF_PSP_IDX_IN_PROG while the insertion is pending,
>   IDPF_PSP_IDX_ERROR if it failed and IDPF_PSP_IDX_DELETED once the key
>   was deleted, see idpf_psp_idx_valid().
> - idpf_psp_saidx_ok() checks the SA indexes returned by the CP against
>   the SA index width negotiated for the adapter.
>
> Signed-off-by: Stan Iliev <stani@google.com>

not hooked up to the driver API yet, and same for the rest of the
series. I will just ack as the FW IPC vs. the PSP driver API
implementation is of less interest to me.

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 51 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    | 31 +++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 30 +++++++++++
>  3 files changed, 112 insertions(+)
